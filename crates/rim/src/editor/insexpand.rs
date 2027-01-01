//! Insert mode completion of keywords (`insexpand.c`): Ctrl+N and Ctrl+P look for the words of the buffer that start with what
//! was typed before the cursor, show the next one in its place, and Ctrl+E, Ctrl+Y, Ctrl+L, Backspace and the keys typed next
//! work on the list of matches.
//!
//! The list of matches of C is a circular list of `compl_T` linked both ways; here a `Vec` whose first item is
//! `compl_first_match`, closed into a circle (`ins_compl_make_cyclic`) by `Compl::cyclic`. A match added backward goes before
//! the current one, which is how the first item may become one that is not the original text.
//!
//! Ctrl+X starts a mode of its own (`ctrl_x_mode`): whole lines, file names, command-line words, registers, the scroll keys, and
//! a word that continues the one completed before ("Adding", `compl_cont_status`).
//!
//! shortcut: the Ctrl+X modes of included files, definitions and spelling find no match (rim has none of them), the pattern
//! of Ctrl+X Ctrl+K and Ctrl+T is the text even where Neovim leaves `.`, `*`, `[` and `\` unquoted, when someone needs those:
//! `docs/reference/limitations.md`

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

use super::{
    Editor, Mode,
    pum::PumItem,
    script::{Value, auevents},
    wordclass::{Chartab, class, iswordc},
};

const CP_ORIGINAL_TEXT: u8 = 1;
const CP_ICASE: u8 = 2;
const CP_CONT_S_IPOS: u8 = 4;
const CP_EQUAL: u8 = 8;

/// `compl_cont_status`: "normal" or "adding" expansion.
const CONT_ADDING: u8 = 1;
/// A Ctrl+X interrupted the current expansion; it is set only if `CONT_N_ADDS` is set.
const CONT_INTRPT: u8 = 2 + 4;
/// The next Ctrl+X will add-new or expand-current.
const CONT_N_ADDS: u8 = 4;
/// The next Ctrl+X will set the initial position: word-wise expansion goes to `CONT_SOL`.
const CONT_S_IPOS: u8 = 8;
/// The pattern includes the start of the line (word-wise expansion, not Ctrl+X Ctrl+L).
const CONT_SOL: u8 = 16;
/// Ctrl+X Ctrl+N and Ctrl+X Ctrl+P do a local expansion ('complete' is `.`).
const CONT_LOCAL: u8 = 32;

/// `ctrl_x_mode`: which Ctrl+X mode the completion is in.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) enum Cx {
    /// Ctrl+N and Ctrl+P.
    #[default]
    Normal,
    /// Ctrl+X was typed, the key after it says the mode.
    NotDefinedYet,
    Scroll,
    WholeLine,
    Files,
    Tags,
    PathPatterns,
    PathDefines,
    Finished,
    Dictionary,
    Thesaurus,
    Cmdline,
    Function,
    Omni,
    Spell,
    /// `complete()`.
    Eval,
    /// Ctrl+X typed in the mode of Ctrl+X Ctrl+V.
    CmdlineCtrlX,
    Register,
}

impl Cx {
    /// `CTRL_X_WANT_IDENT`: the mode completes an identifier.
    fn want_ident(self) -> bool {
        matches!(
            self,
            Cx::Tags | Cx::PathPatterns | Cx::PathDefines | Cx::Dictionary | Cx::Thesaurus
        )
    }

    /// `ctrl_x_msgs`: the name of the mode that `showmode()` shows.
    fn msg(self) -> Option<&'static str> {
        Some(match self {
            Cx::Normal => " Keyword completion (^N^P)",
            Cx::NotDefinedYet => " ^X mode (^]^D^E^F^I^K^L^N^O^P^Rs^U^V^Y)",
            Cx::WholeLine => " Whole line completion (^L^N^P)",
            Cx::Files => " File name completion (^F^N^P)",
            Cx::Tags => " Tag completion (^]^N^P)",
            Cx::PathPatterns => " Path pattern completion (^N^P)",
            Cx::PathDefines => " Definition completion (^D^N^P)",
            Cx::Dictionary => " Dictionary completion (^K^N^P)",
            Cx::Thesaurus => " Thesaurus completion (^T^N^P)",
            Cx::Cmdline | Cx::CmdlineCtrlX => " Command-line completion (^V^N^P)",
            Cx::Function => " User defined completion (^U^N^P)",
            Cx::Omni => " Omni completion (^O^N^P)",
            Cx::Spell => " Spelling suggestion (^S^N^P)",
            Cx::Register => " Register completion (^N^P)",
            Cx::Scroll | Cx::Finished | Cx::Eval => return None,
        })
    }

    /// `ctrl_x_mode_names`: what `complete_info()` and `CompleteDone` call the mode.
    fn name(self) -> &'static str {
        match self {
            Cx::Normal => "keyword",
            Cx::NotDefinedYet => "ctrl_x",
            Cx::Scroll => "scroll",
            Cx::WholeLine => "whole_line",
            Cx::Files => "files",
            Cx::Tags => "tags",
            Cx::PathPatterns => "path_patterns",
            Cx::PathDefines => "path_defines",
            Cx::Finished => "unknown",
            Cx::Dictionary => "dictionary",
            Cx::Thesaurus => "thesaurus",
            Cx::Cmdline | Cx::CmdlineCtrlX => "cmdline",
            Cx::Function => "function",
            Cx::Omni => "omni",
            Cx::Spell => "spell",
            Cx::Eval => "eval",
            Cx::Register => "register",
        }
    }

    /// `ctrl_x_mode_line_or_eval`.
    fn line_or_eval(self) -> bool {
        matches!(self, Cx::WholeLine | Cx::Eval)
    }

    /// `ctrl_x_mode_cmdline`.
    fn cmdline(self) -> bool {
        matches!(self, Cx::Cmdline | Cx::CmdlineCtrlX)
    }
}

const LOCAL_MSG: &str = " Keyword Local completion (^N^P)";

const COT_MENU: u16 = 1;
const COT_MENUONE: u16 = 2;
const COT_LONGEST: u16 = 4;
const COT_NOINSERT: u16 = 8;
const COT_NOSELECT: u16 = 16;
const COT_FUZZY: u16 = 32;
const COT_NOSORT: u16 = 64;
const COT_PREINSERT: u16 = 128;
const COT_NEAREST: u16 = 256;
pub(super) const COT_POPUP: u16 = 512;
pub(super) const COT_PREVIEW: u16 = 1024;

/// One match (`compl_T`).
#[derive(Clone, Debug, Default)]
pub(super) struct Match {
    pub str: String,
    flags: u8,
    /// The sequence number of the "match N of M" message; -1 not known yet, 0 the original text.
    number: i32,
    /// `cp_in_match_array`: the item is in the pop-up menu.
    in_array: bool,
    /// `cp_fname`: the name of the file or buffer the match comes from (not for the current buffer).
    fname: Option<String>,
    /// `cp_text`: what a pop-up menu shows instead of the word, its kind, its menu text and the text of its preview.
    abbr: Option<String>,
    kind: Option<String>,
    menu: Option<String>,
    info: Option<String>,
    /// `cp_user_abbr_hlattr`, `cp_user_kind_hlattr`: the groups (`abbr_hlgroup`, `kind_hlgroup`) the word and the kind are drawn over.
    abbr_hl: Option<String>,
    kind_hl: Option<String>,
    /// `cp_user_data`: what `complete()` gave (none: the empty string).
    user_data: Option<Value>,
    /// `cp_cpt_source_idx`: the item of 'complete' the match came from, -1 for none.
    src: i32,
    /// `cp_score`: the score of a fuzzy match, or how far from the cursor line a match of 'completeopt' `nearest` is; None is
    /// `FUZZY_SCORE_NONE`.
    score: Option<i32>,
    /// `cp_order`: the place in the list when it was first scored (none: not scored yet); equal fuzzy scores keep it.
    order: Option<i32>,
}

/// What the text before the cursor asks for (`compl_pattern`): `\<\k\k`, `\<{c}\k` and `\<{prefix}`.
#[derive(Clone, Debug, Default, PartialEq)]
enum Pat {
    #[default]
    TwoKw,
    OneChar(char),
    Prefix(String),
    /// The text anywhere, also inside a word (the pattern of "Adding" when the text does not start a word).
    Text(String),
    /// A line that starts with the text after its indent (`search_for_exact_line`: Ctrl+X Ctrl+L and `CONT_SOL`); read as a
    /// pattern of a file it is the text anywhere.
    Line(String),
}

/// `ins_compl_next_state_T` (and the `static` of `ins_compl_get_exp`): where the search of the current source stands. The
/// positions are `(line, byte)` with the lines from 1, as `pos_T`.
#[derive(Debug, Default)]
struct Scan {
    e_cpt: String,
    e_pos: usize,
    first: (usize, usize),
    last: (usize, usize),
    prev: (usize, usize),
    cur_is_last: bool,
    found_all: bool,
    set_match_pos: bool,
    /// The buffer that is searched (`ins_buf`), the current one at the start.
    ins_buf: usize,
    /// The window `ins_compl_next_buf` is at for the `w` item (its `static wp`).
    wp: Option<usize>,
    /// `may_advance_cpt_idx`: the item that was taken is done and another one follows: the index of the items goes on.
    advance: bool,
}

/// What an item of 'complete' gives to search (`compl_type`): the words of a loaded buffer, or the words of a file (an unloaded
/// buffer is read as a dictionary).
enum Src {
    Words,
    /// The file to read and the name that is shown for it.
    File(String, String),
    /// The mode of Ctrl+X that is not the one of 'complete' (`type` is `ctrl_x_mode`).
    Mode(Cx),
    /// The function of an item `F` or `o` of 'complete' (`CTRL_X_FUNCTION` with `func_cb`).
    Func(Option<Value>),
    /// The files of an item `k` or `s` of 'complete' (a thesaurus for `s`): the rest of the option from the file the item names, none for
    /// the files of 'dictionary' or 'thesaurus' (`dict`, `DICT_FIRST`).
    Dict(bool, Option<String>),
}

/// `cpt_source_T`: one item of 'complete' in a keyword completion.
#[derive(Clone, Debug, Default)]
struct CptSource {
    /// `cs_max_matches`: the `^N` after the item: at most N of its matches in the menu.
    max_matches: i64,
    /// `cs_startcol`: where the text its function completes starts; -2 when the function failed, -3 for an item that is no function.
    startcol: i64,
    /// `cs_refresh_always`: the function said `refresh: 'always'`.
    refresh_always: bool,
    /// `cs_flag`: the first char of the item (`.` the current buffer).
    flag: char,
}

/// The state of the completion (the `compl_*` variables of `insexpand.c`).
#[derive(Debug, Default)]
pub(super) struct Compl {
    list: Vec<Match>,
    cyclic: bool,
    curr: usize,
    shown: usize,
    old: Option<usize>,
    pub started: bool,
    fwd: bool,
    shows_fwd: bool,
    pending: i32,
    matches: i32,
    /// Byte where the text that is completed starts, and its length.
    pub col: usize,
    length: usize,
    /// Line (from 0) and byte of the start of the text.
    startpos: (usize, usize),
    /// `compl_lnum`: the line (from 0) the completion is in (the new one after "Adding" a line).
    lnum: usize,
    pub orig: String,
    leader: Option<String>,
    pat: Pat,
    get_longest: bool,
    used_match: bool,
    enter_selects: bool,
    restarting: bool,
    ins_end_col: usize,
    /// `compl_match_array`: the items of the pop-up menu, as indexes of the list.
    array: Option<Vec<usize>>,
    selected: i32,
    /// The buffers whose text was all looked at (`b_scanned`).
    scanned: Vec<usize>,
    st: Scan,
    /// The message after the name of the mode (`edit_submode_extra`) and its highlight group.
    pub extra: Option<(String, &'static str)>,
    /// `edit_submode`: the name of the mode that `showmode()` shows after `--`, and whether " Adding" goes before it
    /// (`edit_submode_pre`).
    pub submode: Option<String>,
    pub submode_pre: bool,
    /// `ctrl_x_mode`.
    pub mode: Cx,
    /// `compl_cont_status` and `compl_cont_mode`: how the next Ctrl+X goes on from this completion.
    cont_status: u8,
    cont_mode: Cx,
    /// `compl_pattern` of Ctrl+X Ctrl+F (what `expand_wildcards` is given) and of the completion functions (their `base`).
    pattern: String,
    /// `compl_opt_refresh_always`: the function said `refresh: 'always'`: it is called again for each change of the leader.
    refresh_always: bool,
    /// What `expand_cmdline` gives for Ctrl+X Ctrl+V (`compl_xp`).
    cmd_items: Vec<String>,
    /// `cpt_sources_array` (empty: none) and `cpt_sources_index` (-1 out of the search of the items).
    sources: Vec<CptSource>,
    src_idx: i32,
    /// `compl_autocomplete`: the completion was started by 'autocomplete'.
    pub autocomplete: bool,
    /// The key that started `ins_complete` moves in the matches: no wait of 'autocompletedelay' (`disable_ac_delay`).
    ac_delay_off: bool,
    /// `compl_num_bests`: how many matches share the best fuzzy score (for `longest`).
    num_bests: usize,
    /// `compl_from_nonkeyword`: the completion started after a char that is no keyword char (the text before the cursor is empty).
    from_nonkeyword: bool,
    /// `compl_hi_on_autocompl_longest`: the text autocompletion inserted (the longest common text) is drawn with `PreInsert`.
    hi_on_autocompl_longest: bool,
    /// `compl_timeout_ms` and `compl_time_slice_expired`: the time the current source of 'complete' may take (it halves when one goes
    /// over it), and the source went over it; when the source started (`compl_start_tv`).
    timeout_ms: u64,
    time_slice_expired: bool,
    src_start: Option<std::time::Instant>,
    /// `trigger_complete_changed_event` is running (its `static recursive`).
    changed_recursive: bool,
    /// `compl_interrupted` and `compl_was_interrupted`: a typed key came while the matches were looked for (`complete_check()`).
    interrupted: bool,
    was_interrupted: bool,
    /// The `static count` of `ins_compl_check_keys`: the calls since keys were last looked at.
    check_count: i32,
    /// The key being handled was put in `insert_keys` and in `rec` (what `.` repeats) by the caller.
    key_pushed: bool,
    key_in_rec: bool,
}

impl Compl {
    /// The state at the start: the direction is forward (`static Direction compl_direction = FORWARD`).
    pub(super) fn new() -> Self {
        Self {
            fwd: true,
            shows_fwd: true,
            selected: -1,
            src_idx: -1,
            ..Self::default()
        }
    }

    fn next(&self, i: usize) -> Option<usize> {
        if i + 1 < self.list.len() {
            Some(i + 1)
        } else if self.cyclic && !self.list.is_empty() {
            Some(0)
        } else {
            None
        }
    }

    fn prev(&self, i: usize) -> Option<usize> {
        if i > 0 {
            Some(i - 1)
        } else if self.cyclic && !self.list.is_empty() {
            Some(self.list.len() - 1)
        } else {
            None
        }
    }

    /// `match_at_original_text`.
    fn orig_at(&self, i: usize) -> bool {
        self.list[i].flags & CP_ORIGINAL_TEXT != 0
    }

    /// `is_first_match`.
    fn is_first(&self, i: Option<usize>) -> bool {
        i == Some(0)
    }

    /// `ins_compl_equal`: the match starts with `s` (not looking at case with `CP_ICASE`).
    fn equal(&self, i: usize, s: &str) -> bool {
        let m = &self.list[i];
        if m.flags & CP_ICASE != 0 {
            return strnicmp(&m.str, s);
        }
        m.str.starts_with(s)
    }

    /// `ins_compl_leader`: the leader, else the original text.
    pub(super) fn leader_or_orig(&self) -> &str {
        self.leader.as_deref().unwrap_or(&self.orig)
    }

    /// `ins_compl_has_shown_match`.
    fn has_shown_match(&self) -> bool {
        !(self.cyclic && self.list.len() == 1)
    }

    /// Adds `m` before `at` and moves the indexes that stand after it.
    fn insert_at(&mut self, at: usize, m: Match) {
        self.list.insert(at, m);
        for i in [&mut self.shown].into_iter().chain(self.old.as_mut()) {
            if *i >= at {
                *i += 1;
            }
        }
    }
}

/// `atoi`: the digits at the start, 0 for none.
fn atoi(s: &str) -> i64 {
    let d: String = s.chars().take_while(char::is_ascii_digit).collect();
    d.parse().unwrap_or(0)
}

use super::script::fuzzy::{tolower as lower, toupper as upper};

/// `mb_islower`, `mb_isupper`.
fn is_lower(c: char) -> bool {
    upper(c) != c
}

fn is_upper(c: char) -> bool {
    lower(c) != c
}

/// `STRNICMP(a, b, len)` for `len` the length of `b`: `a` starts with `b` when the case is not looked at.
fn strnicmp(a: &str, b: &str) -> bool {
    let mut ac = a.chars();
    b.chars()
        .all(|c| ac.next().is_some_and(|x| x == c || lower(x) == lower(c)))
}

/// `pat_has_uppercase` of a pattern made of `s` quoted.
fn has_upper(s: &str) -> bool {
    s.chars().any(is_upper)
}

/// The class of the char of the keyword table `kw` that starts a word, for `\<`: a word char whose previous char is not of the
/// same class (`BOW`).
fn bow(line: &str, p: usize, kw: &Chartab) -> bool {
    let Some(c) = line[p..].chars().next() else {
        return false;
    };
    let this = class(c, kw);
    if this <= 1 {
        return false;
    }
    line[..p]
        .chars()
        .next_back()
        .is_none_or(|prev| class(prev, kw) != this)
}

/// `find_word_start`: the first char at or after `p` that is a word char (of any class above 1).
fn find_word_start(line: &str, mut p: usize, kw: &Chartab) -> usize {
    while let Some(c) = line[p..].chars().next() {
        if c == '\n' || class(c, kw) > 1 {
            break;
        }
        p += c.len_utf8();
    }
    p
}

/// `vim_isIDc` of a byte with the default 'isident' (`@,48-57,_,192-255`).
fn is_idc(b: u8) -> bool {
    b.is_ascii_alphabetic() || b.is_ascii_digit() || b == b'_' || b >= 192
}

/// `addstar` for file names: a `*` is added, but not to `*`, `~` alone, a name with `$` in its tail or a `` ` ``; a name that
/// ends in `$` loses it.
fn addstar_files(fname: &str) -> String {
    let mut s = fname.to_string();
    let tail = s.rfind('/').map_or(0, |i| i + 1);
    let mut ends_in_star = s.ends_with('*');
    for b in s.as_bytes()[..s.len().saturating_sub(1)].iter().rev() {
        if *b != b'\\' {
            break;
        }
        ends_in_star = !ends_in_star;
    }
    if (!s.starts_with('~') || tail != 0)
        && !ends_in_star
        && !s[tail..].contains('$')
        && !s.contains('`')
    {
        s.push('*');
    } else if s.ends_with('$') {
        s.pop();
    }
    s
}

/// `find_word_end`: just after the word that starts at `p`.
fn find_word_end(line: &str, mut p: usize, kw: &Chartab) -> usize {
    let Some(first) = line[p..].chars().next() else {
        return p;
    };
    let start = class(first, kw);
    if start > 1 {
        while let Some(c) = line[p..].chars().next() {
            p += c.len_utf8();
            if line[p..]
                .chars()
                .next()
                .is_none_or(|n| class(n, kw) != start)
            {
                break;
            }
            let _ = c;
        }
    }
    p
}

impl Pat {
    /// The text a regexp of this pattern has for 'smartcase'.
    fn has_upper(&self) -> bool {
        match self {
            Pat::TwoKw => false,
            Pat::OneChar(c) => is_upper(*c),
            Pat::Prefix(s) | Pat::Text(s) | Pat::Line(s) => has_upper(s),
        }
    }

    /// `compl_pattern` as the regexp Neovim builds (what a 'thesaurusfunc' gets for the item `s` of 'complete'): `quote_meta` of the text.
    fn vim_pattern(&self) -> String {
        let quote = |s: &str| {
            s.chars().fold(String::new(), |mut o, c| {
                if matches!(c, '.' | '*' | '[' | '~' | '\\' | '^' | '$') {
                    o.push('\\');
                }
                o.push(c);
                o
            })
        };
        match self {
            Pat::TwoKw => "\\<\\k\\k".into(),
            Pat::OneChar(c) => format!("\\<{}\\k", quote(&c.to_string())),
            Pat::Prefix(s) => format!("\\<{}", quote(s)),
            Pat::Text(s) | Pat::Line(s) => quote(s),
        }
    }

    /// The end of the match of the pattern at byte `p` of `line`, which `\<` and the table `kw` allow.
    fn match_at(&self, line: &str, p: usize, ic: bool, kw: &Chartab) -> Option<usize> {
        if !matches!(self, Pat::Text(_) | Pat::Line(_)) && !bow(line, p, kw) {
            return None;
        }
        let eq = |a: char, b: char| a == b || (ic && lower(a) == lower(b));
        match self {
            Pat::TwoKw => {
                let mut it = line[p..].chars();
                let (a, b) = (it.next()?, it.next()?);
                (iswordc(a, kw) && iswordc(b, kw)).then(|| p + a.len_utf8() + b.len_utf8())
            }
            Pat::OneChar(c) => {
                let mut it = line[p..].chars();
                let (a, b) = (it.next()?, it.next()?);
                (eq(a, *c) && iswordc(b, kw)).then(|| p + a.len_utf8() + b.len_utf8())
            }
            Pat::Prefix(s) | Pat::Text(s) | Pat::Line(s) => {
                let mut end = p;
                let mut it = line[p..].chars();
                for c in s.chars() {
                    let a = it.next()?;
                    if !eq(a, c) {
                        return None;
                    }
                    end += a.len_utf8();
                }
                Some(end)
            }
        }
    }

    /// `vim_regexec_multi` from byte `col` of `line`: the first match at or after it.
    fn first_match_from(
        &self,
        line: &str,
        col: usize,
        ic: bool,
        kw: &Chartab,
    ) -> Option<(usize, usize)> {
        let mut p = col;
        while p < line.len() {
            if let Some(e) = self.match_at(line, p, ic, kw) {
                return Some((p, e));
            }
            p += line[p..].chars().next().map_or(1, char::len_utf8);
        }
        None
    }
}

/// The flags of 'completeopt' that matter here (`get_cot_flags`).
fn cot_flags(opt: &str) -> u16 {
    opt.split(',').fold(0, |f, v| {
        f | match v {
            "menu" => COT_MENU,
            "menuone" => COT_MENUONE,
            "longest" => COT_LONGEST,
            "noinsert" => COT_NOINSERT,
            "noselect" => COT_NOSELECT,
            "fuzzy" => COT_FUZZY,
            "nosort" => COT_NOSORT,
            "preinsert" => COT_PREINSERT,
            "nearest" => COT_NEAREST,
            "popup" => COT_POPUP,
            "preview" => COT_PREVIEW,
            _ => 0,
        }
    })
}

/// The char the key is for Insert mode: `Ctrl+N` is 0x0e, Tab is Ctrl+I; none for the keys that are no char.
fn cchar(key: KeyEvent) -> Option<char> {
    match key.code {
        KeyCode::Char(c) if key.modifiers.contains(KeyModifiers::CONTROL) => {
            match c.to_ascii_lowercase() {
                c @ 'a'..='z' => Some(char::from(c as u8 - b'a' + 1)),
                '[' => Some('\x1b'),
                '\\' | '4' => Some('\x1c'),
                ']' | '5' => Some('\x1d'),
                '^' | '6' => Some('\x1e'),
                '_' | '7' => Some('\x1f'),
                _ => None,
            }
        }
        KeyCode::Char(c) => Some(c),
        KeyCode::Tab => Some('\t'),
        _ => None,
    }
}

/// The key is Ctrl and the letter `c`: `Ctrl+N` is `(Char('n'), CONTROL)`.
fn ctrl_key(key: KeyEvent, c: char) -> bool {
    cchar(key) == Some(char::from(c as u8 & 0x1f))
}

/// `vim_isprintc` with the default 'isprint' (`@,161-255`).
fn isprintc(c: char) -> bool {
    let u = c as u32;
    if u >= 0x100 {
        !c.is_control()
    } else {
        (0x20..0x7f).contains(&u) || u >= 0xa1
    }
}

impl Editor {
    pub(super) fn cot(&self) -> u16 {
        cot_flags(&self.effective_completeopt())
    }

    /// `cot_fuzzy`: 'completeopt' has `fuzzy`, not for a thesaurus.
    fn cot_fuzzy(&self) -> bool {
        self.cot() & COT_FUZZY != 0 && self.compl.mode != Cx::Thesaurus
    }

    /// `is_nearest_active`: the matches are sorted by how near the cursor they are.
    fn is_nearest_active(&self) -> bool {
        (self.compl.autocomplete || self.cot() & COT_NEAREST != 0) && !self.cot_fuzzy()
    }

    /// `ins_compl_has_preinsert`: 'completeopt' has `preinsert` and `menuone` without `fuzzy` (autocompletion: `preinsert` without
    /// `fuzzy`, and not with 'ignorecase' without 'infercase').
    fn ins_compl_has_preinsert(&self) -> bool {
        let f = self.cot();
        let o = &self.buf.opts;
        if self.compl.autocomplete && o.ignorecase && !o.infercase {
            return false;
        }
        if self.compl.autocomplete {
            f & (COT_PREINSERT | COT_FUZZY) == COT_PREINSERT
        } else {
            f & (COT_PREINSERT | COT_FUZZY | COT_MENUONE) == COT_PREINSERT | COT_MENUONE
        }
    }

    /// `ins_compl_preinsert_longest`: autocompletion that inserts the longest common text.
    fn ins_compl_preinsert_longest(&self) -> bool {
        self.compl.autocomplete
            && self.cot() & (COT_LONGEST | COT_PREINSERT | COT_FUZZY) == COT_LONGEST
    }

    /// `ins_compl_preinsert_effect`: text was inserted after the cursor (`preinsert`).
    pub(super) fn ins_compl_preinsert_effect(&self) -> bool {
        (self.ins_compl_has_preinsert() || self.ins_compl_preinsert_longest())
            && self.compl_cur_byte() < self.compl.ins_end_col
    }

    /// `ins_compl_col_range_attr` for one line: the bytes of the line of the completion (in the window of the completion) that the text
    /// it inserted takes, after the leader, and the group they are drawn with: `PreInsert` for `preinsert`, else `ComplMatchIns`; none
    /// with `fuzzy` or when the group sets nothing.
    // shortcut: a match of several lines is drawn as text, when rim inserts matches with line breaks as Neovim does.
    pub(super) fn ins_compl_col_range(
        &self,
    ) -> Option<(usize, std::ops::Range<usize>, &'static str)> {
        if !self.in_insert_state()
            || self.cot_fuzzy()
            || self.compl.list.is_empty()
            || (!self.compl.hi_on_autocompl_longest && self.ins_compl_preinsert_longest())
        {
            return None;
        }
        let group = if self.ins_compl_has_preinsert() || self.ins_compl_preinsert_longest() {
            "PreInsert"
        } else {
            "ComplMatchIns"
        };
        if !self.hl_groups.has_attr(group) {
            return None;
        }
        let start = self.compl.col + self.compl.leader_or_orig().len();
        (start < self.compl.ins_end_col).then_some((
            self.compl.lnum,
            start..self.compl.ins_end_col,
            group,
        ))
    }

    /// `fuzzy_match_str` with the keyword chars of the buffer.
    fn fuzzy_score(&self, s: &str, pat: &str) -> Option<i32> {
        super::script::fuzzy::fuzzy_match_str(s, pat, &self.buf.opts.kw)
    }

    /// `pum_wanted`.
    fn pum_wanted(&self) -> bool {
        self.cot() & (COT_MENU | COT_MENUONE) != 0 || self.compl.autocomplete
    }

    /// `stop_arrow`: the first change of an insertion saves the line for undo (the keys of Insert mode did it before they came here,
    /// a `<Cmd>` mapping did not).
    fn compl_stop_arrow(&mut self) {
        if self.arrow_used {
            self.stop_arrow();
        } else if std::mem::take(&mut self.ins_need_undo) {
            self.u_save_cursor();
        }
    }

    /// The byte of the cursor in its line.
    fn compl_cur_byte(&self) -> usize {
        self.line_byte(self.win.line, self.win.col)
    }

    fn compl_set_cur_byte(&mut self, b: usize) {
        let col = self.line_col(self.win.line, b);
        self.set_col(col);
    }

    fn compl_cur_line(&self) -> String {
        self.buf.doc.text().line(self.win.line).to_string()
    }

    /// `get_compl_len`: from the start of the text that is completed to the cursor.
    fn get_compl_len(&self) -> usize {
        self.compl_cur_byte().saturating_sub(self.compl.col)
    }

    /// `ins_compl_insert_bytes`.
    fn ins_compl_insert_bytes(&mut self, s: &str) {
        if self.replacing.is_some() {
            // `ins_bytes_len`: in Replace mode each char, with its composing chars, takes the place of one.
            for g in super::graphemes::iter(s) {
                self.replace_cluster(g);
            }
        } else if !s.is_empty() {
            self.insert(s);
        }
        self.compl.ins_end_col = self.compl_cur_byte();
    }

    /// `ins_compl_del_pum`.
    fn ins_compl_del_pum(&mut self) {
        if self.compl.array.is_none() {
            return;
        }
        self.pum_undisplay();
        self.compl.array = None;
    }

    /// `ins_compl_free`: the list, the pattern and the leader are gone.
    fn ins_compl_free(&mut self) {
        self.compl.pat = Pat::TwoKw;
        self.compl.leader = None;
        if self.compl.list.is_empty() {
            return;
        }
        self.ins_compl_del_pum();
        self.pum_clear();
        self.compl.list.clear();
        self.compl.cyclic = false;
        self.compl.array = None;
        self.compl.curr = 0;
        self.compl.shown = 0;
        self.compl.old = None;
    }

    /// `ins_compl_clear`: when Insert mode starts.
    pub(super) fn ins_compl_clear(&mut self) {
        // `compl_direction` is not cleared: it is forward until a key says otherwise.
        // (the list and the pop-up menu of an earlier completion go: `complete()` clears and frees one after the other.)
        self.ins_compl_free();
        // `ctrl_x_mode`, `compl_cont_mode` and `edit_submode` are not cleared either.
        let c = &mut self.compl;
        let (fwd, shows_fwd, mode, cont_mode) = (c.fwd, c.shows_fwd, c.mode, c.cont_mode);
        let (submode, submode_pre) = (c.submode.take(), c.submode_pre);
        // (`cpt_sources_clear`: the items of 'complete' go too.)
        self.compl = Compl {
            fwd,
            shows_fwd,
            mode,
            cont_mode,
            submode,
            submode_pre,
            ..Compl::new()
        };
        self.compl.selected = -1;
        // clear v:completed_item
        self.set_completed_item(None);
    }

    /// `ins_compl_restart`: the matches are searched again.
    fn ins_compl_restart(&mut self) {
        self.ins_compl_free();
        self.compl.started = false;
        self.compl.matches = 0;
        self.compl.cont_status = 0;
        self.compl.cont_mode = Cx::Normal;
        // `cpt_sources_clear`
        self.compl.sources.clear();
        self.compl.src_idx = -1;
        self.compl.autocomplete = false;
        self.compl.from_nonkeyword = false;
        self.compl.num_bests = 0;
    }

    /// `ins_compl_add`: false when the match is in the list already (`NOTDONE`).
    fn ins_compl_add(&mut self, s: &str, flags: u8, fwd: bool, fname: Option<&str>) -> bool {
        self.ins_compl_add_scored(s, flags, fwd, fname, None)
    }

    /// `ins_compl_add` with the score of a fuzzy match or of `nearest`.
    fn ins_compl_add_scored(
        &mut self,
        s: &str,
        flags: u8,
        fwd: bool,
        fname: Option<&str>,
        score: Option<i32>,
    ) -> bool {
        let m = Match {
            score,
            str: s.into(),
            flags,
            number: if flags & CP_ORIGINAL_TEXT != 0 { 0 } else { -1 },
            fname: fname.map(str::to_string),
            ..Match::default()
        };
        self.ins_compl_add_match(m, fwd, false)
    }

    /// `ins_compl_add` of a whole match; `adup` takes it also when it is in the list.
    fn ins_compl_add_match(&mut self, mut m: Match, fwd: bool, adup: bool) -> bool {
        m.src = self.compl.src_idx;
        let flags = m.flags;
        // If the same match is already present, don't add it.
        if !adup
            && let Some(i) = (0..self.compl.list.len())
                .find(|&i| !self.compl.orig_at(i) && self.compl.list[i].str == m.str)
        {
            // (the nearer place of a match of `nearest` counts)
            if self.is_nearest_active()
                && let Some(sc) = m.score
                && sc > 0
                && sc < self.compl.list[i].score.unwrap_or(i32::MIN)
            {
                self.compl.list[i].score = Some(sc);
            }
            return false;
        }
        let fuzzy_longest = self.cot_fuzzy() && m.score.is_some() && self.compl.get_longest;
        let longest = !self.cot_fuzzy() && !self.ins_compl_preinsert_longest();
        // Remove any popup menu before changing the list of matches.
        self.ins_compl_del_pum();
        let c = &mut self.compl;
        if c.list.is_empty() {
            c.list.push(m);
            c.curr = 0;
        } else if fuzzy_longest {
            // The direction is ignored when using longest and fuzzy match, because matches are inserted and sorted by score.
            let sc = m.score;
            let at = (1..c.list.len())
                .find(|&i| c.list[i].score < sc)
                .unwrap_or(c.list.len());
            c.insert_at(at, m);
            c.curr = at;
        } else if fwd {
            let at = c.curr + 1;
            c.insert_at(at, m);
            c.curr = at;
        } else if c.cyclic && c.curr == 0 {
            // Before the first match of a circle is the end of it: the first match stays the first.
            let at = c.list.len();
            c.insert_at(at, m);
            c.curr = at;
        } else {
            let at = c.curr;
            c.insert_at(at, m);
            c.curr = at;
        }
        // Find the longest common string if still doing that.
        if c.get_longest && flags & CP_ORIGINAL_TEXT == 0 && longest && c.mode != Cx::Thesaurus {
            let i = c.curr;
            self.ins_compl_longest_match(i);
        }
        true
    }

    /// `ins_compl_add_infercase`: with 'ignorecase' and 'infercase' the case of the typed text is used for the start of the
    /// match and the case of the rest inferred.
    fn ins_compl_add_infercase(
        &mut self,
        s: &str,
        icase: bool,
        cont_s_ipos: bool,
        fname: Option<&str>,
        dir: Option<bool>,
    ) -> bool {
        self.ins_compl_add_infercase_scored(s, icase, cont_s_ipos, fname, dir, None)
    }

    /// `ins_compl_add_infercase` with the score of the match.
    fn ins_compl_add_infercase_scored(
        &mut self,
        s: &str,
        icase: bool,
        cont_s_ipos: bool,
        fname: Option<&str>,
        dir: Option<bool>,
        score: Option<i32>,
    ) -> bool {
        let mut text = s.to_string();
        if self.buf.opts.ignorecase && self.buf.opts.infercase && !s.is_empty() {
            text = self.ins_compl_infercase_gettext(s);
        }
        let mut flags = 0;
        if cont_s_ipos {
            flags |= CP_CONT_S_IPOS;
        }
        if icase {
            flags |= CP_ICASE;
        }
        let fwd = dir.unwrap_or(self.compl.fwd);
        self.ins_compl_add_scored(&text, flags, fwd, fname, score)
    }

    /// `ins_compl_infercase_gettext`.
    fn ins_compl_infercase_gettext(&self, s: &str) -> String {
        let mut wca: Vec<char> = s.chars().collect();
        let orig: Vec<char> = self.compl.orig.chars().collect();
        let (char_len, compl_char_len) = (wca.len(), orig.len());
        let min_len = char_len.min(compl_char_len);
        let mut has_lower = false;
        // Rule 1: Were any chars converted to lower?
        for i in 0..min_len {
            if is_lower(orig[i]) {
                has_lower = true;
                if is_upper(wca[i]) {
                    // Rule 1 is satisfied.
                    for c in &mut wca[compl_char_len.min(char_len)..] {
                        *c = lower(*c);
                    }
                    break;
                }
            }
        }
        // Rule 2: No lower case, 2nd consecutive letter converted to upper case.
        if !has_lower {
            let mut was_letter = false;
            for i in 0..min_len {
                let c = orig[i];
                if was_letter && is_upper(c) && is_lower(wca[i]) {
                    // Rule 2 is satisfied.
                    for c in &mut wca[compl_char_len.min(char_len)..] {
                        *c = upper(*c);
                    }
                    break;
                }
                was_letter = is_lower(c) || is_upper(c);
            }
        }
        // Copy the original case of the part we typed.
        for i in 0..min_len {
            let c = orig[i];
            if is_lower(c) {
                wca[i] = lower(wca[i]);
            } else if is_upper(c) {
                wca[i] = upper(wca[i]);
            }
        }
        wca.into_iter().collect()
    }

    /// `ins_compl_longest_match`: the leader is the text that all the matches added so far start with.
    fn ins_compl_longest_match(&mut self, i: usize) {
        let (s, icase) = (
            self.compl.list[i].str.clone(),
            self.compl.list[i].flags & CP_ICASE != 0,
        );
        let Some(leader) = self.compl.leader.clone() else {
            // First match, use it as a whole.
            self.compl.leader = Some(s.clone());
            let had_match = self.compl_cur_byte() > self.compl.col;
            self.ins_compl_longest_insert(&s);
            // When the match isn't there (to avoid matching itself) remove it again after redrawing.
            if !had_match {
                self.ins_compl_delete(false);
            }
            self.compl.used_match = false;
            return;
        };
        // Reduce the text if this match differs from compl_leader.
        let mut keep = 0;
        let mut it = s.chars();
        for c1 in leader.chars() {
            let Some(c2) = it.next() else { break };
            if if icase {
                lower(c1) != lower(c2)
            } else {
                c1 != c2
            } {
                break;
            }
            keep += c1.len_utf8();
        }
        if keep < leader.len() {
            // Leader was shortened, need to change the inserted text.
            let short = leader[..keep].to_string();
            self.compl.leader = Some(short.clone());
            let had_match = self.compl_cur_byte() > self.compl.col;
            self.ins_compl_longest_insert(&short);
            if !had_match {
                self.ins_compl_delete(false);
            }
        }
        self.compl.used_match = false;
    }

    /// `ins_compl_longest_insert`.
    fn ins_compl_longest_insert(&mut self, prefix: &str) {
        self.ins_compl_delete(false);
        let len = self.get_compl_len();
        self.ins_compl_insert_bytes(prefix.get(len..).unwrap_or(""));
    }

    /// `ins_compl_delete`: the text that was inserted for the completion is taken away (down to what the leader and the original
    /// text have in common with `new_leader`).
    fn ins_compl_delete(&mut self, new_leader: bool) {
        let mut orig_col = 0;
        if new_leader {
            let leader = self.compl.leader_or_orig();
            for (a, b) in self.compl.orig.chars().zip(leader.chars()) {
                if a != b {
                    break;
                }
                orig_col += a.len_utf8();
            }
        }
        // In insert mode: Delete the typed part.
        let mut col = self.compl.col
            + if self.compl.cont_status & CONT_ADDING != 0 {
                self.compl.length
            } else {
                orig_col
            };
        // (`preinsert`: what is after the cursor goes, the leader stays.)
        if self.ins_compl_preinsert_effect() {
            col += self.compl.leader_or_orig().len();
            let end = self.compl.ins_end_col;
            self.compl_set_cur_byte(end);
        }
        let cur = self.compl_cur_byte();
        if cur > col && self.replacing.is_some() {
            // In replace mode: Put the old characters back, if any (`backspace_until_column`).
            self.compl_stop_arrow();
            while self.compl_cur_byte() > col {
                self.win.col -= 1;
                self.replace_do_bs();
            }
            self.compl.ins_end_col = self.compl_cur_byte();
        } else if cur > col {
            self.compl_stop_arrow();
            let start = self.line_byte_to_offset(col);
            let end = self.offset();
            self.edit_delete(start..end);
            self.compl_set_cur_byte(col);
            self.compl.ins_end_col = col;
        }
        self.set_completed_item(None);
    }

    /// The offset of byte `b` of the cursor line.
    fn line_byte_to_offset(&self, b: usize) -> usize {
        self.buf.doc.text().line_to_offset(self.win.line) + b
    }

    /// `ins_compl_insert`: the shown match is inserted in place of the text.
    fn ins_compl_insert(&mut self, move_cursor: bool) {
        self.ins_compl_insert_ex(move_cursor, false);
    }

    /// `find_common_prefix`: the text the matches in the menu share (of the current buffer only with `curbuf_only`), when it is longer
    /// than the leader; less a word after the cursor it would repeat.
    fn find_common_prefix(&mut self, curbuf_only: bool) -> Option<String> {
        if self.compl.sources.is_empty() {
            return None;
        }
        let p_inf = self.global_opts.infercase;
        let (ic, scs) = (self.buf.opts.ignorecase, self.buf.opts.smartcase);
        let leaders: Vec<Option<String>> = (0..self.compl.list.len())
            .map(|i| self.leader_for(i))
            .collect();
        let lead = self.compl.leader_or_orig().to_string();
        let mut count = vec![0i64; self.compl.sources.len()];
        let mut first: Option<String> = None;
        let mut len = 0usize;
        let c = &mut self.compl;
        for i in 0..c.list.len() {
            let leader = &leaders[i];
            // Apply 'smartcase' behavior during normal mode
            if c.mode == Cx::Normal
                && !p_inf
                && leader
                    .as_deref()
                    .is_some_and(|l| !(ic && !(scs && has_upper(l))))
            {
                c.list[i].flags &= !CP_ICASE;
            }
            if c.orig_at(i) || !leader.as_deref().is_none_or(|l| c.equal(i, l)) {
                continue;
            }
            // Limit number of items from each source if max_items is set.
            let src = c.list[i].src;
            let mut exceeded = false;
            if src >= 0
                && let Some(n) = count.get_mut(src as usize)
            {
                *n += 1;
                let max = c.sources[src as usize].max_matches;
                exceeded = max > 0 && *n > max;
            }
            let from_curbuf =
                src >= 0 && c.sources.get(src as usize).is_some_and(|x| x.flag == '.');
            if exceeded || (curbuf_only && !from_curbuf) {
                continue;
            }
            let m = &c.list[i].str;
            match &first {
                None if m.starts_with(lead.as_str()) => {
                    first = Some(m.clone());
                    len = m.len();
                }
                Some(f) => {
                    len = f
                        .chars()
                        .zip(m.chars())
                        .take_while(|(a, b)| a == b)
                        .map(|(a, _)| a.len_utf8())
                        .sum::<usize>()
                        .min(len);
                    if len == 0 {
                        break;
                    }
                }
                None => {}
            }
        }
        let first = first?;
        if len <= lead.len() {
            return None;
        }
        // Avoid inserting text that duplicates the text already present after the cursor.
        if len == first.len() {
            let line = self.compl_cur_line();
            let cur = self.compl_cur_byte();
            if line[cur..]
                .chars()
                .next()
                .is_some_and(|c| c != ' ' && c != '\t')
            {
                let end = find_word_end(&line, cur, &self.buf.opts.kw);
                let text_len = end - cur;
                if text_len > 0
                    && text_len < len - lead.len()
                    && first.get(len - text_len..len) == Some(&line[cur..end])
                {
                    len -= text_len;
                }
            }
        }
        Some(first[..len].to_string())
    }

    /// `ins_compl_insert`: with `move_cursor` the cursor stays after the leader (`preinsert`), with `insert_prefix` the text the
    /// matches share goes in instead of the shown match (autocompletion with `longest`).
    fn ins_compl_insert_ex(&mut self, move_cursor: bool, insert_prefix: bool) {
        let preinsert = self.ins_compl_has_preinsert();
        let leader_len = self.compl.leader_or_orig().len();
        let len = self.get_compl_len();
        let mut s = self.compl.list[self.compl.shown].str.clone();
        let prefix = if insert_prefix {
            self.find_common_prefix(false)
                .or_else(|| self.find_common_prefix(true))
        } else {
            None
        };
        if let Some(p) = prefix {
            s = p;
        } else if insert_prefix {
            // (the shown match)
        } else {
            // Since completion sources may provide matches with varying start positions, insert only the portion of the match that
            // corresponds to the intended replacement range.
            let skip = self.ins_compl_skip(self.compl.shown);
            s = s[skip..].to_string();
        }
        if len < s.len() {
            self.ins_compl_insert_bytes(&s[len..]);
            // `preinsert`: the cursor stays after the leader, the rest of the match after it.
            if (preinsert || insert_prefix) && move_cursor {
                let b = self
                    .compl_cur_byte()
                    .saturating_sub(s.len().saturating_sub(leader_len));
                self.compl_set_cur_byte(b);
            }
        }
        self.compl.used_match =
            !(self.compl.orig_at(self.compl.shown) || (preinsert && !insert_prefix));
        self.compl.hi_on_autocompl_longest = insert_prefix && move_cursor;
        let shown = self.compl.shown;
        self.set_completed_item(Some(shown));
    }

    /// `ins_compl_dict_alloc`: the items of the Dictionary that tells about match `i`.
    fn ins_compl_dict(&self, i: usize) -> Vec<(&'static str, Value)> {
        let m = &self.compl.list[i];
        let s = |o: &Option<String>| Value::Str(o.clone().unwrap_or_default().into());
        let mut items = vec![
            ("word", Value::Str(m.str.clone().into())),
            ("abbr", s(&m.abbr)),
            // The file name the menu shows when there is no menu text.
            ("menu", s(&m.menu.clone().or_else(|| m.fname.clone()))),
            ("kind", s(&m.kind)),
            ("info", s(&m.info)),
            ("abbr_hlgroup", s(&m.abbr_hl)),
            ("kind_hlgroup", s(&m.kind_hl)),
            (
                "user_data",
                m.user_data.clone().unwrap_or_else(|| Value::Str("".into())),
            ),
        ];
        if m.flags & CP_EQUAL != 0 {
            items.push(("equal", Value::Int(1)));
        }
        items
    }

    /// `v:completed_item`: the match that was inserted, an empty Dictionary when there is none (`set_vim_var_dict`).
    fn set_completed_item(&mut self, i: Option<usize>) {
        use super::script::value::{DI_FIX, DI_RO, DictItem, Lock};
        let items = i.map(|i| self.ins_compl_dict(i)).unwrap_or_default();
        let Value::Dict(d) = Value::dict(Default::default()) else {
            unreachable!()
        };
        d.borrow_mut().lock = Lock::Fixed;
        for (k, v) in items {
            d.borrow_mut().map.insert(
                k.into(),
                DictItem {
                    tv: v,
                    lock: Lock::Unlocked,
                    flags: DI_RO | DI_FIX,
                },
            );
        }
        self.vim_vars
            .borrow_mut()
            .insert("completed_item".into(), Value::Dict(d));
    }

    /// `get_normal_compl_info`: the column, the length and the pattern of the word before the cursor; `startcol` is the cursor
    /// column of a new expansion (an "Adding" one keeps the column it has).
    fn get_normal_compl_info(&mut self, line: &str, startcol: usize, curs_col: usize) {
        let kw = self.buf.opts.kw;
        let adding = self.compl.cont_status & CONT_ADDING != 0;
        if self.compl.cont_status & CONT_SOL != 0 || self.compl.mode == Cx::PathDefines {
            if !adding {
                // (`vim_isIDc` of the bytes before the cursor.)
                let b = line.as_bytes();
                let mut s = startcol;
                while s > 0 && is_idc(b[s - 1]) {
                    s -= 1;
                }
                while !line.is_char_boundary(s) {
                    s += 1;
                }
                self.compl.col += s;
                self.compl.length = curs_col.saturating_sub(s);
            }
            let (col, len) = (self.compl.col, self.compl.length);
            self.compl.pat = Pat::Line(line.get(col..col + len).unwrap_or("").to_string());
        } else if adding {
            let (col, len) = (self.compl.col, self.compl.length);
            let text = line.get(col..col + len).unwrap_or("").to_string();
            let starts_word = line[col..].chars().next().is_some_and(|c| iswordc(c, &kw))
                && !line[..col]
                    .chars()
                    .next_back()
                    .is_some_and(|c| iswordc(c, &kw));
            self.compl.pat = if starts_word {
                Pat::Prefix(text)
            } else {
                Pat::Text(text)
            };
        } else {
            match line[..startcol].chars().next_back() {
                Some(c) if iswordc(c, &kw) => {
                    // Search the point of change class of multibyte character or not a word single byte character backward.
                    let mut start = startcol - c.len_utf8();
                    let base = class(c, &kw);
                    while let Some(p) = line[..start].chars().next_back() {
                        if class(p, &kw) != base {
                            break;
                        }
                        start -= p.len_utf8();
                    }
                    self.compl.col += start;
                    self.compl.length = curs_col - start;
                    self.compl.pat = if self.compl.length == 1 {
                        Pat::OneChar(line[start..].chars().next().unwrap_or('\0'))
                    } else {
                        Pat::Prefix(line[start..curs_col].to_string())
                    };
                }
                _ => {
                    // Match any word of at least two chars.
                    self.compl.pat = Pat::TwoKw;
                    self.compl.col += curs_col;
                    self.compl.length = 0;
                    self.compl.from_nonkeyword = true;
                }
            }
        }
        // Call functions in 'complete' with 'findstart=1'
        if self.compl.mode == Cx::Normal && self.compl.cont_status & CONT_LOCAL == 0 {
            // ^N completion, not complete() or ^X^N
            self.setup_cpt_sources();
            self.prepare_cpt_compl_funcs();
        }
    }

    /// `get_wholeline_compl_info`: the text from the indent to the cursor.
    fn get_wholeline_compl_info(&mut self, line: &str, curs_col: usize) {
        let col = line.len() - line.trim_start_matches([' ', '\t']).len();
        // cursor in indent: empty pattern
        let len = curs_col.saturating_sub(col);
        self.compl.col = col;
        self.compl.length = len;
        self.compl.pat = Pat::Line(line[col..col + len].to_string());
    }

    /// `get_filename_compl_info`: the file name before the cursor, the chars of 'isfname' back from it.
    fn get_filename_compl_info(&mut self, line: &str, mut startcol: usize, curs_col: usize) {
        let tab = super::script::isfname_table(&self.buf.opts.isfname).unwrap_or([false; 256]);
        let isfilec = |c: char| c as u32 >= 0x100 || tab[c as usize];
        // Go back to just before the first filename character.
        if startcol > 0 {
            let prev = |p: usize| line[..p].char_indices().next_back().map_or(0, |(i, _)| i);
            let at = |p: usize| line[p..].chars().next().unwrap_or('\0');
            let mut p = prev(startcol);
            while p > 0 && isfilec(at(p)) {
                p = prev(p);
            }
            startcol = if p == 0 && isfilec(at(p)) {
                0
            } else {
                p + at(p).len_utf8()
            };
        }
        self.compl.col += startcol;
        self.compl.length = curs_col - startcol;
        self.compl.pattern = addstar_files(&line[self.compl.col..curs_col]);
    }

    /// `get_cmdline_compl_info`: the line up to the cursor is a command line; what it completes starts where `set_cmd_context`
    /// says (at the cursor when nothing is completed there).
    fn get_cmdline_compl_info(&mut self, line: &str, curs_col: usize) {
        match self
            .path_candidates(&line[..curs_col], false)
            .or_else(|| self.candidates(&line[..curs_col]))
        {
            Some(c) => {
                self.compl.col = c.start.min(curs_col);
                self.compl.cmd_items = c.items;
            }
            None => {
                // No completion possible, use an empty pattern to get a "pattern not found" message.
                self.compl.col = curs_col;
                self.compl.cmd_items.clear();
            }
        }
        self.compl.length = curs_col - self.compl.col;
    }

    /// The Funcref of 'completefunc' (Ctrl+X Ctrl+U) or 'omnifunc' of the buffer, with the name of the option; none when it is empty.
    fn compl_func(&self) -> (Option<Value>, &'static str) {
        let o = &self.buf.opts;
        // `get_insert_callback` of `CTRL_X_THESAURUS`: the buffer's own 'thesaurusfunc', else the global one.
        if self.compl.mode == Cx::Thesaurus {
            return (
                self.tsrfu_cb()
                    .filter(|_| !self.gl_value("thesaurusfunc").is_empty()),
                "thesaurusfunc",
            );
        }
        if self.compl.mode == Cx::Function {
            (
                o.cfu_cb.0.clone().filter(|_| !o.completefunc.is_empty()),
                "completefunc",
            )
        } else {
            (
                o.ofu_cb.0.clone().filter(|_| !o.omnifunc.is_empty()),
                "omnifunc",
            )
        }
    }

    /// Calls the completion function `cb` with `findstart` and `base`, the text locked; `None` when the call failed (its error is
    /// given).
    fn call_compl_func(&mut self, cb: &Value, findstart: i64, base: &str) -> Option<Value> {
        // Lock the text to avoid weird things from happening.
        self.scripts.textlock += 1;
        let r = self.call_value(
            cb,
            vec![Value::Int(findstart), Value::Str(base.into())],
            None,
        );
        self.scripts.textlock -= 1;
        // (An exception that nothing caught was reported: its message is empty here.)
        r.map_err(|m| {
            if !m.is_empty() {
                self.error(m);
            }
        })
        .ok()
    }

    /// The cursor went back where it was after a completion function: `E840` when it could not (`e_compldel`).
    fn compl_func_cursor_back(&mut self, pos: (usize, usize)) -> bool {
        let n = self.line_count();
        let line = pos.0.min(n - 1);
        self.win.line = line;
        self.set_col(self.line_col(line, pos.1.min(self.buf.doc.text().line(line).len())));
        self.validate_cursor();
        if (self.win.line, self.compl_cur_byte()) != pos {
            self.error("E840: Completion function deleted text".to_string());
            return false;
        }
        true
    }

    /// `get_userdefined_compl_info`: 'completefunc' or 'omnifunc' called with `findstart` 1 says where the text it completes starts (the
    /// cursor for a column out of the line); -2 cancels, -3 also leaves the mode of Ctrl+X. False when it failed.
    fn get_userdefined_compl_info(&mut self, curs_col: usize) -> bool {
        let (cb, name) = self.compl_func();
        let Some(cb) = cb else {
            // `get_complete_funcname`: an empty option is an error; a value with no Funcref (a `:set` that failed freed it) is a call
            // that fails (-2).
            let val = match name {
                "completefunc" => self.buf.opts.completefunc.clone(),
                "omnifunc" => self.buf.opts.omnifunc.clone(),
                _ => self.gl_value("thesaurusfunc"),
            };
            if val.is_empty() {
                self.error(format!("E764: Option '{name}' is not set"));
            }
            return false;
        };
        let pos = (self.win.line, curs_col);
        let r = self.call_compl_func(&cb, 1, "");
        let col = match r {
            // `tv_get_number_chk`
            Some(v) => self.nr_chk(&v).unwrap_or(-1),
            None => -2,
        };
        if !self.compl_func_cursor_back(pos) {
            return false;
        }
        // Return value -2 means the user complete function wants to cancel the complete without an error, do the same if the function
        // did not execute successfully.
        if col == -2 || self.aborting() {
            return false;
        }
        // Return value -3 does the same as -2 and leaves CTRL-X mode.
        if col == -3 {
            self.compl.mode = Cx::Normal;
            self.compl.submode = None;
            if !self.buf.opts.shortmess('c') {
                self.msgs.clear();
            }
            return false;
        }
        // Reset extended parameters of completion, when starting new completion.
        self.compl.refresh_always = false;
        // `set_compl_globals`
        let startcol = if col < 0 || col as usize > curs_col {
            curs_col
        } else {
            col as usize
        };
        let line = self.compl_cur_line();
        let startcol = (0..=startcol)
            .rev()
            .find(|&c| line.is_char_boundary(c))
            .unwrap_or(0);
        self.compl.pattern = line[startcol..curs_col].to_string();
        self.compl.col = startcol;
        self.compl.length = curs_col - startcol;
        true
    }

    /// `expand_by_function`: 'completefunc' or 'omnifunc' (or the function of an item of 'complete', `cb`) called with `findstart` 0
    /// and the text gives the matches: a List, or a Dictionary with `words` and `refresh`.
    fn expand_by_function(&mut self, cb: Option<Value>, base: &str) {
        let Some(cb) = cb else { return };
        let pos = (self.win.line, self.compl_cur_byte());
        let r = self.call_compl_func(&cb, 0, base);
        if !self.compl_func_cursor_back(pos) {
            return;
        }
        match r {
            Some(Value::List(l)) => {
                let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
                self.ins_compl_add_list(&items);
            }
            // `ins_compl_add_dict`: Check for optional "refresh" item.
            Some(Value::Dict(d)) => {
                let get = |k: &str| d.borrow().map.get(k).map(|i| i.tv.clone());
                self.compl.refresh_always =
                    matches!(get("refresh"), Some(Value::Str(v)) if &*v == "always");
                // Add completions from a "words" list.
                if let Some(Value::List(l)) = get("words") {
                    let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
                    self.ins_compl_add_list(&items);
                }
            }
            _ => {}
        }
    }

    /// The items of 'complete' as `copy_option_part` gives them (blanks and commas between them skipped, `\,` a comma).
    fn cpt_entries(cpt: &str) -> Vec<String> {
        let mut out = Vec::new();
        let mut it = cpt.chars().peekable();
        loop {
            while it.next_if(|&c| c == ',' || c == ' ').is_some() {}
            if it.peek().is_none() {
                return out;
            }
            let mut e = String::new();
            while let Some(c) = it.next() {
                if c == '\\' && it.peek() == Some(&',') {
                    e.push(',');
                    it.next();
                } else if c == ',' {
                    break;
                } else {
                    e.push(c);
                }
            }
            out.push(e);
        }
    }

    /// `set_cpt_callbacks`: the Funcrefs of the items `F{func}` of the buffer's 'complete' (one place for each item), for the buffer and
    /// for the new buffers unless `:setlocal` set it.
    pub(super) fn set_cpt_callbacks(&mut self, scope: super::options::Scope) {
        let cbs: Vec<super::options::OptCb> = Self::cpt_entries(&self.buf.opts.complete.clone())
            .into_iter()
            .map(|e| {
                let name = e.split('^').next().unwrap_or("");
                let cb = if name.len() > 1 && name.starts_with('F') {
                    self.option_set_callback_func(&name[1..]).ok().flatten()
                } else {
                    None
                };
                super::options::OptCb(cb)
            })
            .collect();
        if scope != super::options::Scope::Global {
            self.buf.opts.cpt_cbs = cbs.clone();
        }
        if scope != super::options::Scope::Local {
            self.global_opts.cpt_cbs = cbs;
        }
    }

    /// `get_callback_if_cpt_func`: the function of the item `idx` of 'complete': `o` 'omnifunc', `F` 'completefunc', `F{func}` its own;
    /// `None` when the item is no function (or `F{func}` has none), `Some(None)` for an empty option.
    fn cpt_callback(&self, entry: &str, idx: usize) -> Option<Option<Value>> {
        let o = &self.buf.opts;
        match entry.as_bytes() {
            [b'o', ..] => Some(o.ofu_cb.0.clone().filter(|_| !o.omnifunc.is_empty())),
            [b'F'] | [b'F', b'^', ..] => {
                Some(o.cfu_cb.0.clone().filter(|_| !o.completefunc.is_empty()))
            }
            [b'F', ..] => o.cpt_cbs.get(idx).and_then(|c| c.0.clone()).map(Some),
            _ => None,
        }
    }

    /// `setup_cpt_sources`: an entry for each item of 'complete', with the number after its `^`.
    fn setup_cpt_sources(&mut self) {
        self.compl.sources = Self::cpt_entries(&self.buf.opts.complete)
            .iter()
            .map(|e| CptSource {
                max_matches: e.split_once('^').map_or(0, |(_, n)| atoi(n)),
                flag: e.chars().next().unwrap_or(' '),
                ..CptSource::default()
            })
            .collect();
        self.compl.src_idx = -1;
    }

    /// `get_userdefined_compl_info` for a function of 'complete': called with `findstart` 1; the column it said, and whether it can be
    /// used (-2 and -3 cannot).
    fn cpt_func_startcol(&mut self, cb: Option<Value>, curs_col: usize) -> (bool, i64) {
        let pos = (self.win.line, curs_col);
        let r = match &cb {
            Some(cb) => self.call_compl_func(cb, 1, ""),
            None => None,
        };
        let col = match r {
            Some(v) => self.nr_chk(&v).unwrap_or(-1),
            None => -2,
        };
        if !self.compl_func_cursor_back(pos) {
            return (false, -2);
        }
        if col == -2 || col == -3 || self.aborting() {
            return (false, col);
        }
        self.compl.refresh_always = false;
        (true, col)
    }

    /// `prepare_cpt_compl_funcs`: the functions of 'complete' say where their text starts (`findstart` 1).
    fn prepare_cpt_compl_funcs(&mut self) {
        let curs = self.compl_cur_byte();
        for (idx, e) in Self::cpt_entries(&self.buf.opts.complete.clone())
            .iter()
            .enumerate()
        {
            let startcol = match self.cpt_callback(e, idx) {
                Some(cb) => match self.cpt_func_startcol(cb, curs) {
                    (false, -3) => {
                        if let Some(s) = self.compl.sources.get_mut(idx) {
                            s.refresh_always = false;
                        }
                        -3
                    }
                    (false, _) => -2,
                    (true, c) if c < 0 || c as usize > curs => curs as i64,
                    (true, c) => c,
                },
                None => -3,
            };
            if let Some(s) = self.compl.sources.get_mut(idx) {
                s.startcol = startcol;
            }
        }
    }

    /// `get_cpt_func_completion_matches`: the matches of the function of the current item of 'complete', for the text from where it
    /// said (the text before `compl_col` is put in front of the original text); its `refresh` is remembered.
    fn get_cpt_func_completion_matches(&mut self, cb: Option<Value>) {
        let Some(src) = self
            .compl
            .sources
            .get(self.compl.src_idx.max(0) as usize)
            .cloned()
        else {
            return;
        };
        if src.startcol == -2 || src.startcol == -3 {
            return;
        }
        // `set_compl_globals(.., true)`
        let col = self.compl.col;
        let base = if (src.startcol as usize) < col {
            let line = self.compl_cur_line();
            format!(
                "{}{}",
                line.get(src.startcol as usize..col).unwrap_or(""),
                self.compl.orig
            )
        } else {
            self.compl.orig.clone()
        };
        // Insert the leader string (previously removed) before expansion.
        if !src.refresh_always {
            let leader = self.compl.leader_or_orig().to_string();
            self.ins_compl_insert_bytes(&leader);
        }
        self.expand_by_function(cb, &base);
        if !src.refresh_always {
            self.ins_compl_delete(false);
        }
        let r = std::mem::take(&mut self.compl.refresh_always);
        if let Some(s) = self
            .compl
            .sources
            .get_mut(self.compl.src_idx.max(0) as usize)
        {
            s.refresh_always = r;
        }
    }

    /// `may_advance_cpt_index`: an item of 'complete' follows (in `rest`) while the items are being searched.
    fn may_advance_cpt_index(&self, rest: &str) -> bool {
        self.compl.src_idx != -1 && !rest.trim_start_matches([',', ' ']).is_empty()
    }

    /// `ins_compl_check_keys`: every `frequency` calls while the matches are looked for (not under `:normal` or `feedkeys()` with `x`,
    /// unless it is `complete_check()`: `in_func`), a key that waits is looked at: a Ctrl+N or Ctrl+P (or a key of the menu) is taken and
    /// shows the next match, any other key that was typed (but `Ctrl+R`), or any key for `complete_check()` but under `@r`, interrupts the search; with no key, the time of the source of
    /// 'complete' is checked. A match asked for by a key (`compl_pending`) is inserted now, before the other matches are found.
    pub(super) fn ins_compl_check_keys(&mut self, frequency: i32, in_func: bool) {
        // Don't check when reading keys from a script, :normal or feedkeys(). That would break the test scripts.
        if !in_func && self.ex_normal_busy() {
            return;
        }
        // Only do this at regular intervals
        self.compl.check_count += 1;
        if self.compl.check_count < frequency {
            return;
        }
        self.compl.check_count = 0;
        // Check for a typed key. Do use mappings, otherwise vim_is_ctrl_x_key() can't do its work correctly.
        if self.tb.is_empty() && self.exec_normal == 0 {
            self.typeahead_from_terminal();
        }
        let front = self.peek_mapped();
        let waiting = match front {
            Some(f) => Some((f.ev, f.typed)),
            // An event of the terminal that is no key (a click) was typed.
            None if self.tb.is_empty()
                && self.exec_normal == 0
                && self.poll_input(false).is_some() =>
            {
                Some((None, true))
            }
            None => None,
        };
        match waiting {
            Some((Some(ev), _))
                if self.vim_is_ctrl_x_key(ev) && !ctrl_key(ev, 'x') && !ctrl_key(ev, 'r') =>
            {
                // Eat the character
                self.tb.pop_front();
                self.compl.shows_fwd = Self::ins_compl_key2dir(ev);
                let (count, insert) = (
                    self.ins_compl_key2count(ev),
                    !matches!(ev.code, KeyCode::Up | KeyCode::Down),
                );
                self.ins_compl_next(false, count, insert);
            }
            // Typed keys that get mapped lose KeyTyped. Still let complete_check() interrupt, except during @r replay.
            Some((ev, typed))
                if !ev.is_some_and(|ev| ctrl_key(ev, 'r'))
                    && (typed || (in_func && self.reg_executing.is_none())) =>
            {
                self.compl.interrupted = true
            }
            Some(_) => {}
            None => {
                let c = &self.compl;
                let normal_mode_strict = c.mode == Cx::Normal
                    && c.cont_status & CONT_LOCAL == 0
                    && !c.sources.is_empty()
                    && c.src_idx >= 0;
                if normal_mode_strict && (c.autocomplete || self.global_opts.completetimeout > 0) {
                    self.check_elapsed_time();
                }
            }
        }
        if self.compl.pending != 0
            && self.cot() & (COT_NOINSERT | COT_FUZZY) == 0
            && (!self.compl.autocomplete || self.ins_compl_has_preinsert())
        {
            // Insert the first match immediately and advance compl_shown_match, before finding other matches.
            let todo = self.compl.pending.abs();
            self.compl.pending = 0;
            self.ins_compl_next(false, todo, true);
        }
    }

    /// `ctrl_x_mode_not_default`.
    pub(super) fn ctrl_x_mode_not_default(&self) -> bool {
        self.compl.mode != Cx::Normal
    }

    /// `ins_compl_interrupted`: a typed key or the time of the source stops the search.
    pub(super) fn ins_compl_interrupted(&self) -> bool {
        self.compl.interrupted || self.compl.time_slice_expired
    }

    /// The `msg_progress` of a buffer or a file of 'dictionary' that is scanned (not with `C` in 'shortmess' nor for 'autocomplete'):
    /// cut to the row, not in the history, drawn at once (the scan may be long), and the `Progress` event (pattern `nvim`).
    fn compl_scanning_msg(&mut self, text: String) {
        if self.buf.opts.shortmess('C') || self.compl.autocomplete {
            return;
        }
        let text = self.msg_may_trunc(text);
        self.capture_msg(&text, false);
        if self.scripts.msg_silent == 0 {
            let keep = self.buf.opts.msg_history;
            self.msgs
                .show_with(super::messages::Level::More, text, keep, false);
            if let Some(mut flush) = self.flusher.take() {
                flush(self);
                self.flusher = Some(flush);
            }
        }
        if self.au.has_event(auevents::EVENT_PROGRESS) {
            self.apply_autocmds(auevents::EVENT_PROGRESS, Some("nvim"), None, true, None);
        }
    }

    /// `msg_progress(NULL, "nvim.completion", "success", ...)`: the `Progress` event, then an empty message (`msg_start`).
    fn compl_progress_end(&mut self) {
        if self.au.has_event(auevents::EVENT_PROGRESS) {
            self.apply_autocmds(auevents::EVENT_PROGRESS, Some("nvim"), None, true, None);
        }
        self.capture_msg("", false);
    }

    /// `compl_source_start_timer`: the time of the next source of 'complete' starts now.
    fn compl_source_start_timer(&mut self) {
        if self.compl.autocomplete || self.global_opts.completetimeout > 0 {
            self.compl.src_start = Some(std::time::Instant::now());
            self.compl.time_slice_expired = false;
        }
    }

    /// `check_elapsed_time`: the source went over its time: its search stops and the next source gets half of it (5 ms at least).
    fn check_elapsed_time(&mut self) {
        let c = &mut self.compl;
        if c.src_start
            .is_some_and(|t| t.elapsed().as_millis() as u64 > c.timeout_ms)
        {
            c.time_slice_expired = true;
            if c.timeout_ms > 5 {
                c.timeout_ms /= 2;
            }
        }
    }

    /// `advance_cpt_sources_index_safe`
    fn advance_cpt_sources_index_safe(&mut self) -> bool {
        let c = &mut self.compl;
        if c.src_idx >= 0 && (c.src_idx as usize) + 1 < c.sources.len() {
            c.src_idx += 1;
            return true;
        }
        let i = c.src_idx;
        self.error(format!("E684: List index out of range: {i}"));
        false
    }

    /// `get_leader_for_startcol`: the leader a match is compared with: for a function of 'complete' that starts before `compl_col` the
    /// text before it is put in front; with no leader yet the original text, or nothing for such a function.
    fn leader_for(&self, i: usize) -> Option<String> {
        let c = &self.compl;
        let src = c.list[i].src;
        if c.sources.is_empty() || src < 0 {
            return c.leader.clone();
        }
        let startcol = c.sources.get(src as usize).map_or(-3, |s| s.startcol);
        let Some(leader) = &c.leader else {
            return if startcol < 0 || startcol >= c.col as i64 {
                Some(c.orig.clone())
            } else {
                None
            };
        };
        if c.col == 0 {
            return Some(leader.clone());
        }
        if startcol >= 0 && (startcol as usize) < c.col {
            let line = self.compl_cur_line();
            return Some(format!(
                "{}{leader}",
                line.get(startcol as usize..c.col).unwrap_or("")
            ));
        }
        Some(leader.clone())
    }

    /// `is_cpt_func_refresh_always`
    fn is_cpt_func_refresh_always(&self) -> bool {
        self.compl.sources.iter().any(|s| s.refresh_always)
    }

    /// `remove_old_matches`: the matches of the current item of 'complete' go (its function is asked again).
    fn remove_old_matches(&mut self) {
        let c = &mut self.compl;
        if c.src_idx < 0 || c.list.is_empty() {
            return;
        }
        let forward = c.list[0].src < 0;
        (c.fwd, c.shows_fwd) = (forward, forward);
        let idx = c.src_idx;
        let mut shown_removed = false;
        let mut i = 0;
        while i < c.list.len() {
            if c.list[i].src == idx {
                shown_removed |= c.shown == i;
                c.list.remove(i);
                if c.shown > i {
                    c.shown -= 1;
                }
            } else {
                i += 1;
            }
        }
        c.old = None;
        if shown_removed {
            c.shown = if forward {
                0
            } else {
                c.list.len().saturating_sub(1)
            };
        }
        // Re-assign compl_curr_match
        c.curr = 0;
        for (i, m) in c.list.iter().enumerate() {
            if if forward { m.src < idx } else { m.src > idx } {
                c.curr = if forward {
                    i
                } else {
                    (i + 1).min(c.list.len() - 1)
                };
            } else {
                break;
            }
        }
    }

    /// `cpt_compl_refresh`: the functions of 'complete' that said `refresh: 'always'` are asked again for the new leader.
    fn cpt_compl_refresh(&mut self) {
        // Make the completion list linear (non-cyclic)
        self.compl.cyclic = false;
        let entries = Self::cpt_entries(&self.buf.opts.complete.clone());
        self.compl.src_idx = 0;
        for (idx, e) in entries.iter().enumerate() {
            if self
                .compl
                .sources
                .get(idx)
                .is_some_and(|s| s.refresh_always)
                && let Some(cb) = self.cpt_callback(e, idx)
            {
                self.remove_old_matches();
                let curs = self.compl_cur_byte();
                let (ok, mut startcol) = self.cpt_func_startcol(cb.clone(), curs);
                if !ok {
                    if startcol == -3 {
                        self.compl.sources[idx].refresh_always = false;
                    } else {
                        startcol = -2;
                    }
                } else if startcol < 0 || startcol as usize > curs {
                    startcol = curs as i64;
                }
                self.compl.sources[idx].startcol = startcol;
                if ok {
                    self.get_cpt_func_completion_matches(cb);
                }
            }
            if idx + 1 < entries.len() && self.compl.src_idx != -1 {
                self.advance_cpt_sources_index_safe();
            }
        }
        self.compl.src_idx = -1;
        // Make the list cyclic
        self.compl.matches = self.ins_compl_make_cyclic();
    }

    /// `ins_compl_need_restart`: we didn't complete finding matches, or the function said `refresh: 'always'`.
    fn ins_compl_need_restart(&self) -> bool {
        self.compl.was_interrupted
            || (matches!(self.compl.mode, Cx::Function | Cx::Omni) && self.compl.refresh_always)
    }

    /// `thesaurus_func_complete`: Ctrl+X Ctrl+T with a 'thesaurusfunc'.
    fn thesaurus_func_complete(&self, m: Cx) -> bool {
        m == Cx::Thesaurus && !self.gl_value("thesaurusfunc").is_empty()
    }

    /// The value of a global-local option the buffer sees: its own, else the global one.
    pub(super) fn gl_value(&self, name: &str) -> String {
        match self.buf.opts.gl_local(name) {
            Some(l) if !l.is_empty() => l.to_string(),
            _ => self
                .global_opts
                .clone()
                .gl_pair(name)
                .map(|(v, _)| v.clone())
                .unwrap_or_default(),
        }
    }

    /// `get_insert_callback` of `CTRL_X_THESAURUS`: the buffer's own Funcref of 'thesaurusfunc', else the global one.
    fn tsrfu_cb(&self) -> Option<Value> {
        let o = &self.buf.opts;
        if o.local_thesaurusfunc.is_empty() {
            self.global_opts.tsrfu_cb.0.clone()
        } else {
            o.tsrfu_cb.0.clone()
        }
    }

    /// `compl_get_info`: the pattern, the column and the length of the text the mode completes; false when it failed.
    /// `compl_match_curr_select`: `selected` is the index, among the matches that are not the original text, of the current one.
    pub(super) fn compl_match_curr_select(&self, selected: i64) -> bool {
        if selected < 0 || self.compl.list.is_empty() {
            return false;
        }
        let cur = self.compl.list[self.compl.curr].number;
        let selected_idx = (0..self.compl.list.len())
            .filter(|&i| !self.compl.orig_at(i))
            .position(|i| self.compl.list[i].number == cur);
        selected_idx.is_some_and(|i| i as i64 == selected)
    }

    fn compl_get_info(&mut self, line: &str, startcol: usize, curs_col: usize) -> bool {
        let m = self.compl.mode;
        if m == Cx::Normal
            || m == Cx::Register
            || (m.want_ident() && !self.thesaurus_func_complete(m))
        {
            self.get_normal_compl_info(line, startcol, curs_col);
        } else if m.line_or_eval() {
            self.get_wholeline_compl_info(line, curs_col);
        } else if m == Cx::Files {
            self.get_filename_compl_info(line, startcol, curs_col);
        } else if m == Cx::Cmdline {
            self.get_cmdline_compl_info(line, curs_col);
        } else if matches!(m, Cx::Function | Cx::Omni) || self.thesaurus_func_complete(m) {
            return self.get_userdefined_compl_info(curs_col);
        } else {
            // shortcut: no spelling in rim: the word before the cursor is completed with no suggestion, when rim gets 'spell'.
            self.get_normal_compl_info(line, startcol, curs_col);
        }
        true
    }

    /// `ins_compl_continue_search`: the same mode of Ctrl+X was interrupted: the text from `compl_startpos` to the cursor is the
    /// pattern that adds a new word (or line) after the one completed.
    fn ins_compl_continue_search(&mut self, line: &str) {
        // it is a continued search
        self.compl.cont_status &= !CONT_INTRPT;
        let m = self.compl.mode;
        let cur = self.compl_cur_byte();
        if matches!(m, Cx::Normal | Cx::PathPatterns | Cx::PathDefines) {
            if self.compl.startpos.0 != self.win.line {
                // line (probably) wrapped, set compl_startpos to the first non_blank in the line, if it is not a wordchar include it
                // to get a better pattern, but then we don't want the "\\<" prefix, check it below.
                let col = line.len() - line.trim_start_matches([' ', '\t']).len();
                self.compl.col = col;
                self.compl.startpos = (self.win.line, col);
                self.compl.cont_status &= !CONT_SOL;
            } else {
                // S_IPOS was set when we inserted a word that was at the beginning of the line, which means that we'll go to SOL mode
                // but first we need to redefine compl_startpos.
                if self.compl.cont_status & CONT_S_IPOS != 0 {
                    self.compl.cont_status |= CONT_SOL;
                    let from = (self.compl.length + self.compl.startpos.1).min(line.len());
                    self.compl.startpos.1 =
                        line.len() - line[from..].trim_start_matches([' ', '\t']).len();
                }
                self.compl.col = self.compl.startpos.1;
            }
            self.compl.length = cur.saturating_sub(self.compl.col);
            self.compl.cont_status |= CONT_ADDING | CONT_N_ADDS;
            if self.compl.length < 1 {
                self.compl.cont_status &= CONT_LOCAL;
            }
        } else if m.line_or_eval() || m == Cx::Register {
            self.compl.cont_status = CONT_ADDING | CONT_N_ADDS;
        } else {
            self.compl.cont_status = 0;
        }
    }

    /// `ins_compl_start`: the first time Ctrl+N or Ctrl+P is typed in a row.
    fn ins_compl_start(&mut self) -> bool {
        self.compl_stop_arrow();
        let mut line = self.compl_cur_line();
        let curs_col = self.compl_cur_byte();
        self.compl.pending = 0;
        self.compl.lnum = self.win.line;
        if self.compl.cont_status & CONT_INTRPT == CONT_INTRPT
            && self.compl.cont_mode == self.compl.mode
        {
            // this same ctrl-x_mode has been interrupted previously. Continue the completion.
            self.ins_compl_continue_search(&line);
        } else {
            self.compl.cont_status &= CONT_LOCAL;
        }
        // column where searched text starts
        let mut startcol = 0;
        let c = &mut self.compl;
        if c.cont_status & CONT_ADDING == 0 {
            // normal expansion
            c.cont_mode = c.mode;
            if c.mode != Cx::Normal {
                // Remove LOCAL if ctrl_x_mode != CTRL_X_NORMAL
                c.cont_status = 0;
            }
            c.cont_status |= CONT_N_ADDS;
            c.startpos = (self.win.line, curs_col);
            startcol = curs_col;
            c.col = 0;
        }
        // Work out completion pattern and original text -- webb
        if !self.compl_get_info(&line, startcol, curs_col) {
            return false;
        }
        // If "line" was changed while getting completion info get it again.
        line = self.compl_cur_line();
        let sm = !self.buf.opts.shortmess('c');
        if self.compl.cont_status & CONT_ADDING != 0 {
            if sm {
                self.compl.submode_pre = true;
            }
            if self.compl.mode.line_or_eval() {
                // Insert a new line, keep indentation but ignore 'comments'.
                self.compl.startpos = (self.win.line, self.compl.col);
                let com = std::mem::take(&mut self.buf.opts.comments);
                self.newline();
                self.buf.opts.comments = com;
                self.compl_redo_insert(&[KeyEvent::from(KeyCode::Enter)]);
                line = self.compl_cur_line();
                self.compl.length = 0;
                self.compl.col = self.compl_cur_byte();
                self.compl.lnum = self.win.line;
            }
        } else {
            self.compl.submode_pre = false;
            self.compl.startpos.1 = self.compl.col;
        }
        if sm && !self.compl.autocomplete {
            let local = self.compl.cont_status & CONT_LOCAL != 0;
            self.compl.submode = if local {
                Some(LOCAL_MSG.into())
            } else {
                self.compl.mode.msg().map(str::to_string)
            };
        }
        // (`-- Searching...` is shown, then the message is cleared.)
        self.compl.extra = None;
        // If any of the original typed text has been changed we need to fix the redo buffer.
        self.ins_compl_fix_redo_buf_for_leader(None);
        // Always add completion for the original text.
        self.compl.orig = line
            .get(self.compl.col..self.compl.col + self.compl.length)
            .unwrap_or("")
            .to_string();
        let flags = CP_ORIGINAL_TEXT
            | if self.buf.opts.ignorecase {
                CP_ICASE
            } else {
                0
            };
        let orig = self.compl.orig.clone();
        let fwd = self.compl.fwd;
        self.ins_compl_add(&orig, flags, fwd, None)
    }

    /// `ins_compl_skip`: how many bytes of match `i` are already in front of `compl_col` (its source of 'complete' starts before it).
    fn ins_compl_skip(&self, i: usize) -> usize {
        let m = &self.compl.list[i];
        let Some(sc) = (m.src >= 0)
            .then(|| self.compl.sources.get(m.src as usize).map(|x| x.startcol))
            .flatten()
        else {
            return 0;
        };
        if sc < 0 || sc as usize >= self.compl.col {
            return 0;
        }
        let skip = self.compl.col - sc as usize;
        if skip <= m.str.len() && m.str.is_char_boundary(skip) {
            skip
        } else {
            0
        }
    }

    /// `ins_compl_fixRedoBufForLeader`: what `.` repeats is the text that is there now: a Backspace for each char of the original
    /// text that changed and the rest of `ptr`, or of the leader.
    fn ins_compl_fix_redo_buf_for_leader(&mut self, ptr: Option<&str>) {
        let Some(ptr) = ptr
            .map(str::to_string)
            .or_else(|| self.compl.leader.clone())
        else {
            return;
        };
        let orig = self.compl.orig.clone();
        let mut len = 0;
        // Find length of common prefix between original text and new completion.
        for (a, b) in orig.bytes().zip(ptr.bytes()) {
            if a != b {
                break;
            }
            len += 1;
        }
        // Adjust length to not break inside a multi-byte character.
        while !orig.is_char_boundary(len) {
            len -= 1;
        }
        let mut keys: Vec<KeyEvent> = orig[len..]
            .chars()
            .map(|_| KeyEvent::from(KeyCode::Backspace))
            .collect();
        keys.extend(ptr[len..].chars().map(|c| KeyEvent::from(KeyCode::Char(c))));
        self.compl_redo_insert(&keys);
    }

    /// Keys that `.` repeats for what the completion did, before the key being handled (`AppendToRedobuff`).
    fn compl_redo_insert(&mut self, keys: &[KeyEvent]) {
        let keys = keys.to_vec();
        let at = self.insert_keys.len()
            - usize::from(self.compl.key_pushed && !self.insert_keys.is_empty());
        if self.compl.key_in_rec {
            let at = self.rec.len() - 1;
            self.rec.splice(at..at, keys.iter().copied());
        } else if !self.replaying && self.mode == Mode::Insert {
            self.rec.extend(keys.iter().copied());
        }
        self.insert_keys.splice(at..at, keys);
    }

    /// `ins_compl_key2dir`: backward for Ctrl+P and Ctrl+L.
    fn ins_compl_key2dir(key: KeyEvent) -> bool {
        !(ctrl_key(key, 'p')
            || ctrl_key(key, 'l')
            || matches!(key.code, KeyCode::PageUp | KeyCode::Up))
    }

    /// `ins_compl_pum_key`: a key that only works while the menu is shown, to move in it.
    fn ins_compl_pum_key(&self, key: KeyEvent) -> bool {
        self.pum_visible()
            && matches!(
                key.code,
                KeyCode::PageUp | KeyCode::PageDown | KeyCode::Up | KeyCode::Down
            )
    }

    /// `ins_compl_key2count`: one match for most keys, a page of the menu (less a few lines of context) for PageUp and PageDown.
    fn ins_compl_key2count(&self, key: KeyEvent) -> i32 {
        if self.ins_compl_pum_key(key) && matches!(key.code, KeyCode::PageUp | KeyCode::PageDown) {
            let h = self.pum.height;
            return if h > 3 { h - 2 } else { h };
        }
        1
    }

    /// `searchit` for the pattern of the completion in the buffer `buf`, from `pos` (`(line from 1, byte)`, line 0 is above the
    /// first one) in the direction of `fwd`, looking at 'wrapscan' as `ws`: the match found is the new `pos`. A match at `pos`
    /// itself is not taken.
    fn compl_searchit(
        &self,
        buf: usize,
        pos: &mut (usize, usize),
        fwd: bool,
        ic: bool,
        ws: bool,
    ) -> bool {
        let Some(b) = self.buffer(buf) else {
            return false;
        };
        let kw = b.opts.kw;
        let n = b.doc.text().line_count();
        let line_of = |l: usize| b.doc.text().line(l - 1).to_string();
        let (start_l, start_c) = *pos;
        let start_char_len = if (1..=n).contains(&pos.0) {
            let ln = line_of(pos.0);
            ln.get(pos.1..)
                .and_then(|t| t.chars().next())
                .map_or(1, char::len_utf8)
        } else {
            1
        };
        let extra_col = if fwd { start_char_len } else { 0 };
        let mut at_first_line = true;
        if pos.0 == 0 {
            *pos = (1, 0);
            at_first_line = false;
        }
        // Start searching in current line, unless searching backwards and we're in column 0.
        let mut lnum = if !fwd && start_c == 0 {
            at_first_line = false;
            pos.0 as i64 - 1
        } else {
            pos.0 as i64
        };
        let pat = &self.compl.pat;
        for lp in 0..=1 {
            while lnum > 0 && lnum <= n as i64 {
                let l = lnum as usize;
                let ln = line_of(l);
                let mut found: Option<usize> = None;
                if let Some(m) = pat.first_match_from(&ln, 0, ic, &kw) {
                    if fwd && at_first_line {
                        // Forward search in the first line: the match should be after the start position, else continue at
                        // the end of the match.
                        let mut cur = Some(m);
                        while let Some((s, e)) = cur {
                            if s >= start_c + extra_col {
                                break;
                            }
                            cur = if e >= ln.len() {
                                None
                            } else {
                                pat.first_match_from(&ln, e, ic, &kw)
                            };
                        }
                        found = cur.map(|c| c.0);
                    } else if !fwd {
                        // The last match of the line, or the last one before the cursor if we're on that line.
                        let mut cur = Some(m);
                        while let Some((s, e)) = cur {
                            if lp == 1 || l < start_l || (l == start_l && s < start_c + extra_col) {
                                found = Some(s);
                            } else {
                                break;
                            }
                            cur = if e >= ln.len() {
                                None
                            } else {
                                pat.first_match_from(&ln, e, ic, &kw)
                            };
                        }
                    } else {
                        found = Some(m.0);
                    }
                    if let Some(c) = found {
                        *pos = (l, c);
                        return true;
                    }
                }
                // if second loop, stop where started
                if lp == 1 && l == start_l {
                    break;
                }
                lnum += if fwd { 1 } else { -1 };
                at_first_line = false;
            }
            at_first_line = false;
            if !ws || lp == 1 {
                break;
            }
            // If 'wrapscan' is set we continue at the other end of the file.
            lnum = if fwd { 1 } else { n as i64 };
        }
        false
    }

    /// `search_for_exact_line`: the next line in the direction of `fwd` that starts, after its indent, with the text of the pattern
    /// (the whole of it when "Adding" a line, empty lines then too); `pos` goes there.
    fn search_for_exact_line(
        &self,
        buf: usize,
        pos: &mut (usize, usize),
        fwd: bool,
        ic: bool,
        ws: bool,
    ) -> bool {
        let Some(b) = self.buffer(buf) else {
            return false;
        };
        let n = b.doc.text().line_count();
        let Pat::Line(pat) = &self.compl.pat else {
            return false;
        };
        let adding_line =
            self.compl.cont_status & CONT_ADDING != 0 && self.compl.cont_status & CONT_SOL == 0;
        let mut start = 0;
        loop {
            let mut l = pos.0 as i64 + if fwd { 1 } else { -1 };
            if l < 1 {
                if !ws {
                    pos.0 = 1;
                    break;
                }
                l = n as i64;
            } else if l > n as i64 {
                pos.0 = 1;
                if !ws {
                    break;
                }
                l = 1;
            }
            pos.0 = l as usize;
            if pos.0 == start {
                break;
            }
            if start == 0 {
                start = pos.0;
            }
            let line = b.doc.text().line(pos.0 - 1).to_string();
            let p = line.trim_start_matches([' ', '\t']);
            pos.1 = line.len() - p.len();
            // when adding lines the matching line may be empty but it is not ignored because we are interested in the next line
            if adding_line {
                if if ic {
                    p.chars().map(lower).eq(pat.chars().map(lower))
                } else {
                    p == pat
                } {
                    return true;
                }
            } else if !p.is_empty()
                && if ic {
                    strnicmp(p, pat)
                } else {
                    p.starts_with(pat.as_str())
                }
            {
                return true;
            }
        }
        false
    }

    /// `ins_compl_get_next_word_or_line`: what the match at `pos` of buffer `buf` adds: the word there, or for "Adding" the word
    /// after the text (joined with the first word of the next line when the text ends the line), the whole next line for lines.
    /// With it whether it came from the next line (`cont_s_ipos`).
    fn ins_compl_get_next_word_or_line(
        &self,
        buf: usize,
        pos: (usize, usize),
    ) -> Option<(String, bool)> {
        let b = self.buffer(buf)?;
        let n = b.doc.text().line_count();
        let line_at = |l: usize| b.doc.text().line(l - 1).to_string();
        let adding = self.compl.cont_status & CONT_ADDING != 0;
        let kw = self.buf.opts.kw;
        let len = self.compl.length;
        if self.compl.mode.line_or_eval() {
            let l = line_at(pos.0);
            if !adding {
                return Some((l[pos.1.min(l.len())..].to_string(), false));
            }
            if pos.0 >= n {
                return None;
            }
            let next = line_at(pos.0 + 1);
            // The indent goes, except with 'paste'.
            let t = if self.buf.opts.paste {
                &next[..]
            } else {
                next.trim_start_matches([' ', '\t'])
            };
            return Some((t.to_string(), false));
        }
        let line = line_at(pos.0);
        let ptr = &line[pos.1.min(line.len())..];
        let mut tmp = 0;
        if adding && len <= ptr.len() {
            tmp = len;
            // Skip if already inside a word.
            if ptr
                .get(tmp..)
                .and_then(|t| t.chars().next())
                .is_some_and(|c| class(c, &kw) >= 2)
            {
                return None;
            }
            // Find start of next word.
            tmp = find_word_start(ptr, tmp, &kw);
        }
        // Find end of this word.
        let end = find_word_end(ptr, tmp, &kw);
        let mut word = ptr[..end].to_string();
        let mut s_ipos = false;
        if adding && word.len() == len {
            if pos.0 < n {
                // Try next line, if any. the new word will be "join" as if the normal command "J" was used.
                let next = line_at(pos.0 + 1);
                let p = next.trim_start_matches([' ', '\t']);
                let e = find_word_end(p, find_word_start(p, 0, &kw), &kw);
                if e > 0 {
                    if !p.starts_with(')') && !word.ends_with('\t') {
                        if !word.ends_with(' ') {
                            word.push(' ');
                        }
                        // 'joinspaces': a second space after a `.`, `?` or `!`.
                        let b = word.as_bytes();
                        if self.buf.opts.joinspaces
                            && matches!(b.get(b.len().wrapping_sub(2)), Some(b'.' | b'?' | b'!'))
                        {
                            word.push(' ');
                        }
                    }
                    word.push_str(&p[..e]);
                    s_ipos = true;
                }
            }
            if word.len() == len {
                return None;
            }
        }
        Some((word, s_ipos))
    }

    /// `search_for_fuzzy_match`: the next word (the next line for Ctrl+X Ctrl+L) of buffer `buf` from `pos` in the direction of `fwd`
    /// that `pat` fuzzy matches, with its score; `pos` goes after it. The search ends where it started (`start` in the current buffer,
    /// the last line in another one), or at the end without 'wrapscan' (`ws`).
    fn search_for_fuzzy_match(
        &self,
        buf: usize,
        pos: &mut (usize, usize),
        pat: &str,
        fwd: bool,
        start: (usize, usize),
        ws: bool,
    ) -> Option<(String, i32)> {
        let b = self.buffer(buf)?;
        let n = b.doc.text().line_count() as i64;
        let kw = self.buf.opts.kw;
        let whole_line = self.compl.mode == Cx::WholeLine;
        let circly_end = if buf == self.buf.id {
            (start.0 as i64, start.1)
        } else {
            (n, 0)
        };
        let mut cur = (pos.0 as i64, pos.1);
        let dir = if fwd { 1 } else { -1 };
        if whole_line && start.0 != pos.0 {
            cur.0 += dir;
        }
        let mut looped_around = false;
        loop {
            // Check if looped around and back to start position
            if looped_around
                && if whole_line {
                    cur.0 == circly_end.0
                } else {
                    cur == circly_end
                }
            {
                return None;
            }
            if cur.0 >= 1 && cur.0 <= n {
                let line = b.doc.text().line(cur.0 as usize - 1).to_string();
                let from = if whole_line { 0 } else { cur.1.min(line.len()) };
                if from < line.len() {
                    if !whole_line {
                        // `fuzzy_match_str_in_line`: the words of the line from the position, the first one that matches.
                        let mut p = from;
                        while p < line.len() {
                            let start_w = find_word_start(&line, p, &kw);
                            if start_w >= line.len() {
                                break;
                            }
                            let end = find_word_end(&line, start_w, &kw);
                            if let Some(sc) = self.fuzzy_score(&line[start_w..end], pat) {
                                *pos = (cur.0 as usize, end);
                                return Some((line[start_w..end].to_string(), sc));
                            }
                            p = end;
                            while let Some(c) = line[p..].chars().next() {
                                if iswordc(c, &kw) {
                                    break;
                                }
                                p += c.len_utf8();
                            }
                        }
                        if looped_around && cur.0 == circly_end.0 {
                            return None;
                        }
                    } else {
                        let p = line.trim_start_matches([' ', '\t']);
                        if let Some(sc) = self.fuzzy_score(p, pat) {
                            *pos = (cur.0 as usize, cur.1);
                            return Some((p.to_string(), sc));
                        }
                    }
                }
            }
            // Move to the next line or previous line based on direction
            cur.0 += dir;
            if cur.0 > n || cur.0 < 1 {
                if !ws {
                    return None;
                }
                cur.0 = if fwd { 1 } else { n };
                looped_around = true;
            }
            cur.1 = 0;
        }
    }

    /// `dec`: one char back, onto the end of the line above at the first column. -1 at the start of the buffer.
    fn compl_dec(&self, p: &mut (usize, usize)) -> i32 {
        if p.1 > 0 {
            let line = self.buf.doc.text().line(p.0 - 1).to_string();
            let c = line[..p.1.min(line.len())]
                .chars()
                .next_back()
                .map_or(1, char::len_utf8);
            p.1 -= c;
            return 0;
        }
        if p.0 > 1 {
            p.0 -= 1;
            p.1 = self.buf.doc.text().line(p.0 - 1).len();
            return 1;
        }
        -1
    }

    /// `get_next_default_completion`: the next word that matches, added to the list; false when there is none.
    fn get_next_default_completion(&mut self, start: (usize, usize)) -> bool {
        let fwd = self.compl.fwd;
        let buf = self.compl.st.ins_buf;
        let in_curbuf = buf == self.buf.id;
        let o = &self.buf.opts;
        // If 'infercase' is set, don't use 'smartcase' here.
        let inf = self.buffer(buf).is_some_and(|b| b.opts.infercase);
        let scs = o.smartcase && !inf;
        let ic = o.ignorecase && !(scs && self.compl.pat.has_upper());
        let p_ic = o.ignorecase;
        // Buffers other than curbuf are scanned from the beginning or the end but never from the middle, thus setting nowrapscan in
        // this buffers is a good idea, on the other hand, we always set wrapscan for curbuf to avoid missing matches.
        let ws = in_curbuf;
        let fname = if in_curbuf {
            None
        } else {
            self.buffer(buf).and_then(|b| b.path_name())
        };
        let exact_line = self.compl.mode.line_or_eval() || self.compl.cont_status & CONT_SOL != 0;
        let adding = self.compl.cont_status & CONT_ADDING != 0;
        let in_fuzzy_collect = !adding && self.cot_fuzzy() && self.compl.length > 0;
        let leader = self.compl.leader_or_orig().to_string();
        let mut looped_around = false;
        let mut score: Option<i32> = None;
        loop {
            let mut cur = if self.compl.st.cur_is_last {
                self.compl.st.last
            } else {
                self.compl.st.first
            };
            let mut fuzzy_word = None;
            // ctrl_x_mode_line_or_eval() || word-wise search that has added a word that was at the beginning of the line.
            let mut found = if in_fuzzy_collect {
                fuzzy_word = self.search_for_fuzzy_match(buf, &mut cur, &leader, fwd, start, ws);
                if let Some((_, sc)) = &fuzzy_word {
                    score = Some(*sc);
                }
                fuzzy_word.is_some()
            } else if exact_line {
                self.search_for_exact_line(buf, &mut cur, fwd, p_ic, ws)
            } else {
                self.compl_searchit(buf, &mut cur, fwd, ic, ws)
            };
            let st = &mut self.compl.st;
            if st.cur_is_last {
                st.last = cur;
            } else {
                st.first = cur;
            }
            if !self.compl.started || st.set_match_pos {
                // set "compl_started" even on fail
                self.compl.started = true;
                let st = &mut self.compl.st;
                (st.first, st.last, st.set_match_pos) = (cur, cur, false);
            } else if st.first == st.last {
                found = false;
            } else if (fwd && (st.prev.0 > cur.0 || (st.prev.0 == cur.0 && st.prev.1 >= cur.1)))
                || (!fwd && (st.prev.0 < cur.0 || (st.prev.0 == cur.0 && st.prev.1 <= cur.1)))
            {
                // The search went around the buffer and came back to a match it had.
                if looped_around {
                    found = false;
                } else {
                    looped_around = true;
                }
            }
            self.compl.st.prev = cur;
            if !found {
                break;
            }
            // when ADDING, the text before the cursor matches, skip it
            if adding && in_curbuf && start == cur {
                continue;
            }
            let next = match fuzzy_word {
                Some((w, _)) => Some((w, false)),
                None => self.ins_compl_get_next_word_or_line(buf, cur),
            };
            let Some((word, s_ipos)) = next else { continue };
            if self.ins_compl_has_preinsert() && word == self.compl.leader_or_orig() {
                continue;
            }
            if self.is_nearest_active() && in_curbuf {
                score = Some((cur.0 as i64 - (self.win.line as i64 + 1)).abs() as i32);
            }
            if self.ins_compl_add_infercase_scored(
                &word,
                p_ic,
                s_ipos,
                fname.as_deref(),
                None,
                score,
            ) {
                if in_fuzzy_collect && self.compl.list.get(1).is_some_and(|m| m.score == score) {
                    self.compl.num_bests += 1;
                }
                return true;
            }
        }
        false
    }

    /// `get_next_dict_tsr_completion`: the matches of 'thesaurusfunc' (Ctrl+X Ctrl+T, the item `s` of 'complete'), else of the files of
    /// 'dictionary' or 'thesaurus' (or the one an item `k{file}` or `s{file}` names).
    fn get_next_dict_tsr_completion(&mut self, thesaurus: bool, dict: Option<String>) {
        if thesaurus && !self.gl_value("thesaurusfunc").is_empty() {
            let cb = self.tsrfu_cb();
            // (The item `s` of 'complete' gives the function the pattern of the keyword completion.)
            let base = if self.compl.mode == Cx::Thesaurus {
                self.compl.pattern.clone()
            } else {
                self.compl.pat.vim_pattern()
            };
            self.expand_by_function(cb, &base);
            return;
        }
        let first = dict.is_some();
        let dicts = dict
            .unwrap_or_else(|| self.gl_value(if thesaurus { "thesaurus" } else { "dictionary" }));
        self.ins_compl_dictionaries(&dicts, first, thesaurus);
    }

    /// `ins_compl_dictionaries`: the words of the files of the list `dicts` (each name with its wildcards expanded, none with a backtick)
    /// that match the pattern; only the first file for `first` (`DICT_FIRST`).
    fn ins_compl_dictionaries(&mut self, dicts: &str, first: bool, thesaurus: bool) {
        use super::script::expand::{EW_FILE, EW_SILENT};
        let mut dir = self.compl.fwd;
        for name in Self::cpt_entries(dicts) {
            if self.compl.interrupted {
                break;
            }
            let files = if name.contains('`') {
                None
            } else {
                self.expand_wildcards(&[&name], EW_FILE | EW_SILENT)
            };
            for f in files.unwrap_or_default() {
                if self.ins_compl_interrupted() {
                    break;
                }
                self.compl_scanning_msg(format!("Scanning dictionary: {f}"));
                self.ins_compl_files(&f, &f, thesaurus, &mut dir);
            }
            if first {
                break;
            }
        }
    }

    /// `ins_compl_files` for one file: the words that match the pattern in each line (for a thesaurus, at the first one, all the words of
    /// the line). A file that cannot be read adds nothing. `dir` is the direction of the next match: backward only for the first.
    fn ins_compl_files(&mut self, file: &str, name: &str, thesaurus: bool, dir: &mut bool) {
        let Ok(bytes) = std::fs::read(file) else {
            return;
        };
        let text = String::from_utf8_lossy(&bytes);
        let kw = self.buf.opts.kw;
        let o = &self.buf.opts;
        // If 'infercase' is set, don't use 'smartcase' here.
        let scs = o.smartcase && !o.infercase;
        let ic = o.ignorecase && !(scs && self.compl.pat.has_upper());
        let p_ic = o.ignorecase;
        let pat = self.compl.pat.clone();
        let leader = self.compl.leader_or_orig().to_string();
        let fuzzy = self.cot_fuzzy() && !leader.is_empty();
        let mut lines = text.lines();
        while !self.ins_compl_interrupted()
            && let Some(line) = lines.next()
        {
            if fuzzy {
                // The words (the lines for Ctrl+X Ctrl+L) that the leader fuzzy matches.
                let mut p = 0;
                while p < line.len() {
                    let start_w = find_word_start(line, p, &kw);
                    if start_w >= line.len() {
                        break;
                    }
                    let end = find_word_end(line, start_w, &kw);
                    if let Some(sc) = self.fuzzy_score(&line[start_w..end], &leader) {
                        let end = if self.compl.mode.line_or_eval() {
                            line.len()
                        } else {
                            end
                        };
                        // (The direction stays for every match here.)
                        self.ins_compl_add_infercase_scored(
                            &line[start_w..end],
                            p_ic,
                            false,
                            Some(name),
                            Some(*dir),
                            Some(sc),
                        );
                        if self.compl.get_longest
                            && self.compl.mode == Cx::Normal
                            && self.compl.list.get(1).is_some_and(|m| m.score == Some(sc))
                        {
                            self.compl.num_bests += 1;
                        }
                        p = end;
                    } else {
                        p = end;
                        while let Some(c) = line[p..].chars().next() {
                            if iswordc(c, &kw) {
                                break;
                            }
                            p += c.len_utf8();
                        }
                    }
                }
            }
            let mut col = 0;
            while let Some((start, _)) = pat.first_match_from(line, col, ic, &kw).filter(|_| !fuzzy)
            {
                let end = find_word_end(line, start, &kw);
                let mut added = self.ins_compl_add_infercase(
                    &line[start..end],
                    p_ic,
                    false,
                    Some(name),
                    Some(*dir),
                );
                if thesaurus {
                    // For a thesaurus, add all the words in the line
                    added = self.thesaurus_add_words_in_line(name, line, start, *dir);
                }
                if added {
                    // if dir was BACKWARD then honor it just once
                    *dir = true;
                }
                if thesaurus || end >= line.len() {
                    break;
                }
                col = end.max(start + 1);
            }
            self.ins_compl_check_keys(50, false);
        }
    }

    /// `thesaurus_add_words_in_line`: the words of `line` but the one at `skip`, all in the direction `dir`; whether the last one was
    /// added (true when there is none).
    fn thesaurus_add_words_in_line(
        &mut self,
        fname: &str,
        line: &str,
        skip: usize,
        dir: bool,
    ) -> bool {
        let kw = self.buf.opts.kw;
        let p_ic = self.buf.opts.ignorecase;
        let mut status = true;
        let mut p = 0;
        loop {
            // Find start of the next word.  Skip white space and punctuation.
            p = find_word_start(line, p, &kw);
            if p >= line.len() {
                break;
            }
            let wstart = p;
            // Find end of the word. Japanese words may have characters in different classes, only separate words with single-byte
            // non-word characters.
            while let Some(c) = line[p..].chars().next() {
                if c.is_ascii() && !iswordc(c, &kw) {
                    break;
                }
                p += c.len_utf8();
            }
            // Add the word. Skip the regexp match.
            if wstart != skip {
                status = self.ins_compl_add_infercase(
                    &line[wstart..p],
                    p_ic,
                    false,
                    Some(fname),
                    Some(dir),
                );
            }
        }
        status
    }

    /// `ins_compl_next_buf`: the buffer after `buf` that the item `flag` of 'complete' looks at and was not looked at yet: `w` the
    /// buffers of the windows, `b` the loaded buffers, `u` the unloaded ones, `U` the unlisted ones. The current buffer when there
    /// is none (or `buf` is the current one and a window follows).
    fn ins_compl_next_buf(&mut self, buf: usize, flag: char) -> usize {
        let cur = self.buf.id;
        if flag == 'w' {
            // just windows
            let wins = self.win_list();
            let mut wp = self.compl.st.wp.filter(|w| wins.contains(w));
            if buf == cur || wp.is_none() {
                // first call for this flag/expansion or window was closed
                wp = Some(self.win.id);
            }
            let mut w = wp.unwrap_or(self.win.id);
            loop {
                // Move to next window (wrap to first window if at the end).
                let i = wins.iter().position(|&x| x == w).map_or(0, |i| i + 1);
                w = wins.get(i).copied().unwrap_or(wins[0]);
                // Break if we're back at start or found an unscanned buffer (in a focusable window).
                if w == self.win.id
                    || (!self.compl.scanned.contains(&self.win_buf(w))
                        && self.window_by_id(w).is_some_and(|x| x.config.focusable))
                {
                    break;
                }
            }
            self.compl.st.wp = Some(w);
            return self.win_buf(w);
        }
        // 'b' (just loaded buffers), 'u' (just non-loaded buffers) or 'U' (unlisted buffers).
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        let mut at = ids.iter().position(|&i| i == buf).unwrap_or(0);
        loop {
            // Move to next buffer (wrap to first buffer if at the end).
            at = (at + 1) % ids.len();
            let id = ids[at];
            // Break if we're back at start buffer.
            if id == cur {
                return id;
            }
            let b = self.buffer(id).expect("a buffer of the list");
            let skip = if flag == 'U' {
                b.listed
            } else {
                !b.listed || b.unloaded != (flag == 'u')
            };
            // Break if we found a buffer that matches our criteria.
            if !skip && !self.compl.scanned.contains(&id) {
                return id;
            }
        }
    }

    /// `process_next_cpt_value`: the next item of 'complete': what to search for it, `None` when there is nothing to do with it (the
    /// next one is looked at), `Err(())` at the end of the option.
    fn process_next_cpt_value(&mut self, start: (usize, usize)) -> Result<Option<Src>, ()> {
        self.compl.st.found_all = false;
        self.compl.st.advance = false;
        let rest = &self.compl.st.e_cpt[self.compl.st.e_pos..];
        let skip = rest.len() - rest.trim_start_matches([',', ' ']).len();
        self.compl.st.e_pos += skip;
        let rest = self.compl.st.e_cpt[self.compl.st.e_pos..].to_string();
        let flag = rest.chars().next();
        let cur = self.buf.id;
        // Autocompletion after a char that is no keyword char looks only at the functions of 'complete'.
        let skip_source = self.compl.autocomplete && self.compl.from_nonkeyword;
        let expired = self.compl.time_slice_expired;
        if flag == Some('.') && !self.compl.scanned.contains(&cur) && !skip_source && !expired {
            self.compl.st.ins_buf = cur;
            let mut first = start;
            // Move the cursor back one character so that ^N can match the word immediately after the cursor.
            if self.compl.mode == Cx::Normal && !self.cot_fuzzy() && self.compl_dec(&mut first) < 0
            {
                // Move the cursor to after the last character in the buffer, so that word at start of buffer is found correctly.
                let last = self.line_count();
                first = (last, self.buf.doc.text().line(last - 1).len());
            }
            let st = &mut self.compl.st;
            (st.first, st.last) = (first, first);
            // Remember the first match so that the loop stops when we wrap and come back there a second time.
            st.set_match_pos = true;
            return Ok(Some(Src::Words));
        }
        if let Some(f @ ('b' | 'u' | 'w' | 'U')) = flag.filter(|_| !skip_source && !expired) {
            let buf = self.ins_compl_next_buf(self.compl.st.ins_buf, f);
            self.compl.st.ins_buf = buf;
            if buf != cur {
                // Scan a buffer, but not the current one.
                let b = self.buffer(buf).expect("a buffer");
                let scanning = format!("Scanning: {}", b.name());
                if !b.unloaded {
                    let n = b.doc.text().line_count();
                    self.compl.started = true;
                    let st = &mut self.compl.st;
                    (st.first, st.last) = ((n + 1, 0), (0, 0));
                    self.compl_scanning_msg(scanning);
                    return Ok(Some(Src::Words));
                }
                // unloaded buffer, scan like dictionary
                let file = b
                    .path
                    .as_ref()
                    .map(|p| (p.display().to_string(), b.path_name().unwrap_or_default()));
                self.compl.st.found_all = true;
                if file.is_some() {
                    self.compl_scanning_msg(scanning);
                }
                return Ok(file.map(|(f, n)| Src::File(f, n)));
            }
        }
        if rest.is_empty() {
            return Err(());
        }
        // (For Ctrl+X Ctrl+L, and the items of rim that find nothing: tags, included files, 'dictionary'.)
        let src = if self.compl.mode.line_or_eval() {
            None
        } else if matches!(flag, Some('F' | 'o')) {
            let idx = self.compl.src_idx.max(0) as usize;
            let entry = Self::cpt_entries(&rest)
                .into_iter()
                .next()
                .unwrap_or_default();
            self.cpt_callback(&entry, idx).map(Src::Func)
        } else if let Some(f @ ('k' | 's')) = flag.filter(|_| !skip_source) {
            let dict =
                (rest.len() > 1 && !rest[1..].starts_with(',')).then(|| rest[1..].to_string());
            Some(Src::Dict(f == 's', dict))
        } else if matches!(flag, Some(']' | 't')) && !skip_source {
            self.compl_scanning_msg("Scanning tags.".into());
            Some(Src::Mode(Cx::Tags))
        } else {
            None
        };
        // In any case e_cpt is advanced to the next entry.
        let adv = rest.find(',').map_or(rest.len(), |i| i + 1);
        let st = &mut self.compl.st;
        st.e_pos += adv;
        st.found_all = true;
        let rest = st.e_cpt[st.e_pos..].to_string();
        self.compl.st.advance = self.may_advance_cpt_index(&rest);
        Ok(src)
    }

    /// `ins_compl_get_exp`: finds the matches. Returns the number of them, -1 when it is not known.
    fn ins_compl_get_exp(&mut self, ini: (usize, usize)) -> i32 {
        let mut start = (ini.0 + 1, ini.1);
        let mode = self.compl.mode;
        if !self.compl.started {
            self.compl.scanned.clear();
            let cpt = if self.compl.cont_status & CONT_LOCAL != 0 {
                ".".to_string()
            } else {
                self.buf.opts.complete.clone()
            };
            // `strip_caret_numbers_in_place`.
            let cpt: String = cpt
                .split(',')
                .map(|item| match item.find('^') {
                    Some(i) if item[i + 1..].bytes().all(|b| b.is_ascii_digit()) => &item[..i],
                    _ => item,
                })
                .collect::<Vec<_>>()
                .join(",");
            let cur = self.buf.id;
            // In large buffers, timeout may miss nearby matches — search above cursor
            if self.compl.autocomplete && self.is_nearest_active() {
                start = (start.0.saturating_sub(1000).max(1), 0);
            }
            let st = &mut self.compl.st;
            *st = Scan {
                e_cpt: cpt,
                e_pos: 0,
                ins_buf: cur,
                ..Scan::default()
            };
            (st.last, st.first) = (start, start);
        }
        // Remember the last current match.
        self.compl.old = Some(self.compl.curr);
        self.compl.st.cur_is_last = self.compl.fwd;
        let by_cpt = mode == Cx::Normal || mode.line_or_eval();
        let normal_mode_strict = mode == Cx::Normal
            && self.compl.cont_status & CONT_LOCAL == 0
            && !self.compl.sources.is_empty();
        let timed = self.compl.autocomplete || self.global_opts.completetimeout > 0;
        if normal_mode_strict {
            self.compl.src_idx = 0;
            if timed {
                self.compl_source_start_timer();
                self.compl.timeout_ms = if self.compl.autocomplete {
                    self.global_opts.autocompletetimeout.max(80) as u64
                } else {
                    self.global_opts.completetimeout as u64
                };
            }
        }
        let mut found_new_match;
        let mut src = if by_cpt { Src::Words } else { Src::Mode(mode) };
        // For ^N/^P loop over all the flags/windows/buffers in 'complete'.
        loop {
            found_new_match = false;
            self.compl.st.set_match_pos = false;
            // For ^N/^P pick a new entry from e_cpt if compl_started is off, or if found_all says this entry is done.  For ^X^L only
            // use the entries from 'complete' that look in loaded buffers.
            if by_cpt && (!self.compl.started || self.compl.st.found_all) {
                match self.process_next_cpt_value(start) {
                    Err(()) => break,
                    Ok(None) => {
                        if self.compl.st.advance {
                            if !self.advance_cpt_sources_index_safe() {
                                break;
                            }
                            self.compl_source_start_timer();
                        }
                        continue;
                    }
                    Ok(Some(s)) => src = s,
                }
            }
            // LSP servers may sporadically take >1s to respond (e.g., while loading modules), but other sources might already have matches.
            // To show results quickly use a short timeout for keyword completion. Allow longer timeout for non-keyword completion where only
            // function based sources (e.g. LSP) are active.
            let func_timeout = normal_mode_strict && timed && matches!(src, Src::Func(_));
            let timeout_save = self.compl.timeout_ms;
            if func_timeout {
                self.compl.timeout_ms = if self.compl.from_nonkeyword {
                    1000
                } else {
                    300
                };
            }
            // get the next set of completion matches
            match &src {
                Src::Words => {
                    found_new_match = self.get_next_default_completion(start);
                    if !found_new_match && self.compl.st.ins_buf == self.buf.id {
                        self.compl.st.found_all = true;
                    }
                }
                Src::File(f, n) => {
                    let (f, n) = (f.clone(), n.clone());
                    let mut dir = self.compl.fwd;
                    self.ins_compl_files(&f, &n, false, &mut dir);
                }
                Src::Mode(Cx::Files) => self.get_next_filename_completion(),
                Src::Mode(Cx::Cmdline | Cx::CmdlineCtrlX) => self.get_next_cmdline_completion(),
                Src::Mode(Cx::Register) => self.get_register_completion(),
                Src::Mode(Cx::Function | Cx::Omni) => {
                    let (cb, base) = (self.compl_func().0, self.compl.pattern.clone());
                    self.expand_by_function(cb, &base);
                }
                Src::Func(cb) => {
                    let cb = cb.clone();
                    self.get_cpt_func_completion_matches(cb);
                }
                Src::Dict(tsr, dict) => {
                    let (tsr, dict) = (*tsr, dict.clone());
                    self.get_next_dict_tsr_completion(tsr, dict);
                }
                Src::Mode(m @ (Cx::Dictionary | Cx::Thesaurus)) => {
                    let tsr = *m == Cx::Thesaurus;
                    self.get_next_dict_tsr_completion(tsr, None);
                }
                Src::Mode(Cx::Tags) => self.get_next_tag_completion(),
                // shortcut: rim has no include files, 'define' or spelling: no match, when rim gets them.
                Src::Mode(_) => {}
            }
            // check if compl_curr_match has changed, (e.g. other type of expansion added something)
            if !matches!(src, Src::Words) && self.compl.old != Some(self.compl.curr) {
                found_new_match = true;
            }
            if std::mem::take(&mut self.compl.st.advance) {
                if !self.advance_cpt_sources_index_safe() {
                    break;
                }
                self.compl_source_start_timer();
            }
            // break the loop for specialized modes (use 'complete' just for the generic ctrl_x_mode == CTRL_X_NORMAL) or when we've
            // found a new match
            if !by_cpt || found_new_match {
                // Fill the popup menu as soon as possible.
                self.ins_compl_check_keys(0, false);
                if !by_cpt || self.compl.interrupted {
                    break;
                }
                self.compl.started = !self.compl.time_slice_expired;
            } else {
                // Mark a buffer scanned when it has been scanned completely.
                if matches!(src, Src::Words) {
                    let b = self.compl.st.ins_buf;
                    self.compl.scanned.push(b);
                }
                self.compl.started = false;
            }
            // Restore the timeout after collecting matches from function source
            if func_timeout {
                self.compl.timeout_ms = timeout_save;
            }
            // For `^P` completion, reset `compl_curr_match` to the head to avoid mixing matches from different sources.
            if !self.compl.fwd {
                while self.compl.curr > 0 && !self.compl.orig_at(self.compl.curr - 1) {
                    self.compl.curr -= 1;
                }
            }
        }
        self.compl.src_idx = -1;
        self.compl.started = true;
        let st = &self.compl.st;
        if by_cpt && st.e_pos >= st.e_cpt.len() {
            // Got to end of 'complete'.
            found_new_match = false;
        }
        // total of matches, unknown
        let mut match_count = -1;
        if !found_new_match || !by_cpt {
            match_count = self.ins_compl_make_cyclic();
        }
        if self.cot_fuzzy() && self.compl.get_longest && self.compl.num_bests > 0 {
            self.fuzzy_longest_match();
        }
        if let Some(old) = self.compl.old {
            // If several matches were added (FORWARD) or the search failed and has just been made cyclic then we have to move
            // compl_curr_match to the next or previous entry (if any).
            let c = &mut self.compl;
            c.curr = if c.fwd { c.next(old) } else { c.prev(old) }.unwrap_or(old);
        }
        self.may_trigger_modechanged();
        if match_count > 0 && self.compl.mode != Cx::Spell {
            if self.is_nearest_active() && !self.ins_compl_has_preinsert() {
                self.sort_compl_match_list(|a, b| match (a.score, b.score) {
                    (Some(x), Some(y)) => x.cmp(&y),
                    _ => std::cmp::Ordering::Equal,
                });
            }
            if self.cot_fuzzy() && !self.compl.leader_or_orig().is_empty() {
                self.ins_compl_fuzzy_sort();
            }
        }
        match_count
    }

    /// `sort_compl_match_list`: the matches but the original text are sorted (`mergesort_list`: a stable bottom-up merge sort, the
    /// comparison as it is: `nearest` takes a match with no score as equal to any); the indexes of the list follow their matches.
    fn sort_compl_match_list(&mut self, cmp: impl Fn(&Match, &Match) -> std::cmp::Ordering) {
        let c = &mut self.compl;
        if c.list.len() < 3 {
            return;
        }
        // The entry with the original text stays in place: the first one, or the last one for backward completion.
        let range = if c.orig_at(0) {
            1..c.list.len()
        } else if c.orig_at(c.list.len() - 1) {
            0..c.list.len() - 1
        } else {
            return;
        };
        let mut order: Vec<usize> = range.clone().collect();
        let n = order.len();
        let mut size = 1;
        while size < n {
            let mut merged = Vec::with_capacity(n);
            let mut i = 0;
            while i < n {
                let (mid, end) = ((i + size).min(n), (i + 2 * size).min(n));
                let (mut l, mut r) = (i, mid);
                while l < mid || r < end {
                    if r >= end
                        || (l < mid
                            && cmp(&c.list[order[l]], &c.list[order[r]])
                                != std::cmp::Ordering::Greater)
                    {
                        merged.push(order[l]);
                        l += 1;
                    } else {
                        merged.push(order[r]);
                        r += 1;
                    }
                }
                i = end;
            }
            order = merged;
            size *= 2;
        }
        let mut full: Vec<usize> = (0..c.list.len()).collect();
        full.splice(range, order);
        let mut new_of = vec![0; full.len()];
        for (new, &old) in full.iter().enumerate() {
            new_of[old] = new;
        }
        let mut old_list: Vec<Option<Match>> =
            std::mem::take(&mut c.list).into_iter().map(Some).collect();
        c.list = full
            .iter()
            .map(|&o| old_list[o].take().expect("each once"))
            .collect();
        c.curr = new_of[c.curr];
        c.shown = new_of[c.shown];
        c.old = c.old.map(|o| new_of[o]);
        c.cyclic = true;
    }

    /// `set_fuzzy_score`: the score of each match with the leader (its own for a function of 'complete'), else with the original text.
    fn set_fuzzy_score(&mut self) {
        let use_leader = self.compl.leader.as_deref().is_some_and(|l| !l.is_empty());
        if !use_leader && self.compl.orig.is_empty() {
            return;
        }
        let mut next = 0;
        for i in 0..self.compl.list.len() {
            let order = *self.compl.list[i].order.get_or_insert(next);
            next = next.max(order + 1);
            let pat = if use_leader {
                self.leader_for(i).unwrap_or_default()
            } else {
                self.compl.orig.clone()
            };
            self.compl.list[i].score = self.fuzzy_score(&self.compl.list[i].str.clone(), &pat);
        }
    }

    /// `ins_compl_fuzzy_sort`: the matches are scored and sorted by score (not with `nosort`); with `noinsert` the first one is shown.
    fn ins_compl_fuzzy_sort(&mut self) {
        let f = self.cot();
        self.set_fuzzy_score();
        if f & COT_NOSORT == 0 {
            self.sort_compl_match_list(|a, b| b.score.cmp(&a.score).then(a.order.cmp(&b.order)));
            // Reset the shown item since sorting reorders items
            if f & (COT_NOINSERT | COT_NOSELECT) == COT_NOINSERT {
                let c = &mut self.compl;
                let none_selected = c.shown == if c.shows_fwd { 0 } else { c.list.len() - 1 };
                if !none_selected {
                    c.shown = if !c.autocomplete && c.shows_fwd {
                        1.min(c.list.len() - 1)
                    } else {
                        0
                    };
                }
            }
        }
    }

    /// `fuzzy_longest_match`: with `longest` the text the matches with the best score share is inserted (when it starts with the leader).
    fn fuzzy_longest_match(&mut self) {
        let nb = std::mem::take(&mut self.compl.num_bests);
        if nb == 0 {
            return;
        }
        let c = &self.compl;
        let more_candidates = c.list.len() > 2;
        let first = if c.mode == Cx::WholeLine { 0 } else { 1 };
        if nb == 1 {
            // no more candidates insert the match str
            if !more_candidates && let Some(m) = c.list.get(first) {
                let s = m.str.clone();
                self.ins_compl_longest_insert(&s);
            }
            return;
        }
        let bests: Vec<Vec<char>> = c
            .list
            .iter()
            .skip(first)
            .take(nb)
            .map(|m| m.str.chars().collect())
            .collect();
        let prefix = &bests[0];
        let mut plen = prefix.len();
        for m in &bests[1..] {
            let j = prefix
                .iter()
                .zip(m.iter())
                .take(plen)
                .take_while(|(a, b)| a == b)
                .count();
            if j > 0 {
                plen = j;
            }
        }
        let prefix: String = prefix[..plen].iter().collect();
        let leader = self.compl.leader_or_orig().to_string();
        // skip non-consecutive prefixes
        if !leader.is_empty() && !bests[0].iter().collect::<String>().starts_with(&leader) {
            return;
        }
        self.ins_compl_longest_insert(&prefix);
    }

    /// `get_next_tag_completion`: the names of the tags that match the pattern (`TAG_MANY` at most), 'ignorecase' as `ignorecase()`
    /// says for the pattern.
    fn get_next_tag_completion(&mut self) {
        let pat = self.compl.pat.vim_pattern();
        let save_p_ic = self.buf.opts.ignorecase;
        let ic = self.ignorecase_of(&pat, save_p_ic, self.buf.opts.smartcase);
        self.buf.opts.ignorecase = ic;
        // Find up to TAG_MANY matches.  Avoids that an enormous number of matches is found when compl_pattern is empty
        self.tags.at_cursor = true;
        use super::tag::{TAG_INS_COMP, TAG_MANY, TAG_NAMES, TAG_NOIC, TAG_REGEXP, TAG_VERBOSE};
        let flags = TAG_REGEXP
            | TAG_NAMES
            | TAG_NOIC
            | TAG_INS_COMP
            | if self.ctrl_x_mode_not_default() {
                TAG_VERBOSE
            } else {
                0
            };
        let ffname = self
            .buf
            .path
            .as_ref()
            .map(|p| p.to_string_lossy().into_owned());
        let found = self.find_tags(&pat, flags, TAG_MANY, ffname.as_deref());
        if found.ok && !found.matches.is_empty() {
            self.ins_compl_add_matches(found.matches.into_iter().map(|m| m.line).collect(), ic);
        }
        self.tags.at_cursor = false;
        self.buf.opts.ignorecase = save_p_ic;
    }

    /// `ins_compl_add_matches`: the first match goes where the direction says, the others after it.
    fn ins_compl_add_matches(&mut self, matches: Vec<String>, icase: bool) {
        let mut dir = self.compl.fwd;
        for m in matches {
            if self.ins_compl_add(&m, if icase { CP_ICASE } else { 0 }, dir, None) {
                // If dir was BACKWARD then honor it just once.
                dir = true;
            }
        }
    }

    /// `get_next_filename_completion`: the files and directories (with a `/`) the pattern names; a pattern that starts with `~/`
    /// gives them with `~` again.
    fn get_next_filename_completion(&mut self) {
        use super::script::expand::{EW_ADDSLASH, EW_DIR, EW_FILE, EW_SILENT};
        let mut leader = self.compl.leader_or_orig().to_string();
        let mut in_fuzzy_collect = self.cot_fuzzy() && !leader.is_empty();
        let need_collect_bests = in_fuzzy_collect && self.compl.get_longest;
        if in_fuzzy_collect {
            // The directory of the leader is expanded, its last part is matched fuzzily with the names in it.
            match leader.rfind('/') {
                None => self.compl.pattern = "*".into(),
                Some(i) if i + 1 == leader.len() => in_fuzzy_collect = false,
                Some(i) => {
                    self.compl.pattern = format!("{}*", &leader[..=i]);
                    leader = leader[i + 1..].to_string();
                }
            }
        }
        let pat = self.compl.pattern.clone();
        let Some(mut matches) =
            self.expand_wildcards(&[&pat], EW_FILE | EW_DIR | EW_ADDSLASH | EW_SILENT)
        else {
            return;
        };
        // May change home directory back to "~" (`tilde_replace`).
        if pat.starts_with("~/") {
            for m in &mut matches {
                *m = super::script::home_replace(m);
            }
        }
        let wic = super::script::expand::fic() || self.buf.opts.wildignorecase;
        if in_fuzzy_collect {
            let mut scored: Vec<(usize, i32)> = matches
                .iter()
                .enumerate()
                .filter_map(|(i, m)| self.fuzzy_score(m, &leader).map(|sc| (i, sc)))
                .collect();
            // `compare_scores`: the best first, in the order of the names for a tie.
            scored.sort_by(|a, b| b.1.cmp(&a.1).then(a.0.cmp(&b.0)));
            let mut dir = self.compl.fwd;
            let mut max_score = 0;
            for (k, &(i, sc)) in scored.iter().enumerate() {
                if self.ins_compl_add_scored(
                    &matches[i],
                    if wic { CP_ICASE } else { 0 },
                    dir,
                    None,
                    Some(sc),
                ) {
                    dir = true;
                }
                if need_collect_bests && (k == 0 || sc == max_score) {
                    self.compl.num_bests += 1;
                    max_score = sc;
                }
            }
            if self.compl.num_bests > 0 && self.compl.get_longest {
                self.fuzzy_longest_match();
            }
            return;
        }
        self.ins_compl_add_matches(matches, wic);
    }

    /// `get_next_cmdline_completion`: what the command line before the cursor completes to.
    fn get_next_cmdline_completion(&mut self) {
        let items = std::mem::take(&mut self.compl.cmd_items);
        self.compl.cmd_items = items.clone();
        self.ins_compl_add_matches(items, false);
    }

    /// `get_register_completion`: the words of the registers (`0`-`9`, `a`-`z`, `-`) that start with the text, or for "Adding" their
    /// lines.
    // shortcut: with a terminal to ask `*` and `+` give nothing (rim reads the clipboard only with an OSC 52 query, it has no provider
    // to ask), when rim gets a clipboard provider.
    fn get_register_completion(&mut self) {
        let mut dir = self.compl.fwd;
        let adding = self.compl.cont_status & CONT_ADDING != 0;
        let ic = self.buf.opts.ignorecase;
        let kw = self.buf.opts.kw;
        let orig = self.compl.orig.clone();
        // `STRNICMP`/`strncmp` over the bytes of the original text (ASCII case only).
        let starts = |s: &str| {
            s.len() >= orig.len()
                && if ic {
                    s.as_bytes()[..orig.len()].eq_ignore_ascii_case(orig.as_bytes())
                } else {
                    s.as_bytes().starts_with(orig.as_bytes())
                }
        };
        let clip = self.clipboard_reader.is_none();
        for name in ('0'..='9')
            .chain('a'..='z')
            .chain(['-'])
            .chain(['*', '+'].into_iter().filter(|_| clip))
        {
            // `copy_register`: `"*`/`"+` without a provider are what `get_yank_register` falls back to, after its message.
            let reg = if matches!(name, '*' | '+') {
                self.reg(name)
            } else {
                self.regs.get(name).cloned()
            };
            let Some(reg) = reg else {
                continue;
            };
            let body = if reg.kind == super::registers::RegKind::Line {
                reg.text.strip_suffix('\n').unwrap_or(&reg.text)
            } else {
                &reg.text
            };
            for line in body.split('\n') {
                if adding {
                    if !line.is_empty()
                        && starts(line)
                        && self.ins_compl_add_infercase(line, ic, false, None, Some(dir))
                    {
                        dir = true;
                    }
                    continue;
                }
                let mut p = 0;
                while p < line.len() {
                    let old_p = p;
                    p = find_word_start(line, p, &kw);
                    if p >= line.len() {
                        break;
                    }
                    let mut end = find_word_end(line, p, &kw);
                    if end <= p {
                        end = p + line[p..].chars().next().map_or(1, char::len_utf8);
                    }
                    let w = &line[p..end];
                    if !w.is_empty()
                        && starts(w)
                        && self.ins_compl_add_infercase(w, ic, false, None, Some(dir))
                    {
                        dir = true;
                    }
                    p = end;
                    if p <= old_p {
                        p = old_p + line[old_p..].chars().next().map_or(1, char::len_utf8);
                    }
                }
            }
        }
    }

    /// `ins_compl_make_cyclic`: the end of the list is linked to the start; the number of matches (without the original text).
    fn ins_compl_make_cyclic(&mut self) -> i32 {
        if self.compl.list.is_empty() {
            return 0;
        }
        self.compl.cyclic = true;
        self.compl.list.len() as i32 - 1
    }

    /// `ins_compl_update_shown_match`: the match that is shown is one that starts with the leader.
    fn ins_compl_update_shown_match(&mut self) {
        if self.compl.leader.is_none() {
            return;
        }
        // (The leader of each match, `get_leader_for_startcol`; no leader matches any.)
        let eq = |e: &Self, i: usize| e.leader_for(i).is_none_or(|l| e.compl.equal(i, &l));
        while !eq(self, self.compl.shown)
            && self.compl.next(self.compl.shown).is_some()
            && !self.compl.is_first(self.compl.next(self.compl.shown))
        {
            self.compl.shown = self
                .compl
                .next(self.compl.shown)
                .unwrap_or(self.compl.shown);
        }
        // If we didn't find it searching forward, and compl_shows_dir is backward, find the last match.
        let c = &self.compl;
        if !c.shows_fwd
            && !eq(self, c.shown)
            && (c.next(c.shown).is_none() || c.is_first(c.next(c.shown)))
        {
            while !eq(self, self.compl.shown)
                && self.compl.prev(self.compl.shown).is_some()
                && !self.compl.is_first(self.compl.prev(self.compl.shown))
            {
                self.compl.shown = self
                    .compl
                    .prev(self.compl.shown)
                    .unwrap_or(self.compl.shown);
            }
        }
    }

    /// `find_next_match_in_menu`: the next item that is in the pop-up menu (or the original text).
    fn find_next_match_in_menu(&self) -> usize {
        let c = &self.compl;
        let mut m = c.shown;
        loop {
            m = if c.shows_fwd { c.next(m) } else { c.prev(m) }.unwrap_or(m);
            if !(c.next(m).is_some() && !c.list[m].in_array && !c.orig_at(m)) {
                return m;
            }
        }
    }

    /// `find_next_completion_match`: moves to the next match `todo` times. The number of matches found goes to `num_matches`.
    /// -1 when the number of matches is unknown.
    fn find_next_completion_match(
        &mut self,
        allow_get_expansion: bool,
        mut todo: i32,
        advance: bool,
        num_matches: &mut i32,
    ) -> i32 {
        let mut found_end;
        let mut found_compl: Option<usize> = None;
        let no_select = self.cot() & COT_NOSELECT != 0
            || (self.compl.autocomplete && !self.ins_compl_has_preinsert());
        loop {
            todo -= 1;
            if todo < 0 {
                break;
            }
            let c = &self.compl;
            if c.shows_fwd && c.next(c.shown).is_some() {
                let shown = if c.array.is_some() {
                    self.find_next_match_in_menu()
                } else {
                    c.next(c.shown).unwrap_or(c.shown)
                };
                self.compl.shown = shown;
                let c = &self.compl;
                found_end = !c.list.is_empty()
                    && (c.is_first(c.next(c.shown)) || c.is_first(Some(c.shown)));
            } else if !c.shows_fwd && c.prev(c.shown).is_some() {
                found_end = c.is_first(Some(c.shown));
                let shown = if c.array.is_some() {
                    self.find_next_match_in_menu()
                } else {
                    c.prev(c.shown).unwrap_or(c.shown)
                };
                self.compl.shown = shown;
                found_end |= self.compl.is_first(Some(shown));
            } else {
                if !allow_get_expansion {
                    if advance {
                        if !self.compl.shows_fwd {
                            self.compl.pending -= todo + 1;
                        } else {
                            self.compl.pending += todo + 1;
                        }
                    }
                    return -1;
                }
                if !no_select && advance {
                    if !self.compl.shows_fwd {
                        self.compl.pending -= 1;
                    } else {
                        self.compl.pending += 1;
                    }
                }
                // Find matches.
                *num_matches = self.ins_compl_get_exp(self.compl.startpos);
                // handle any pending completions
                let c = &mut self.compl;
                while c.pending != 0 && c.fwd == c.shows_fwd && advance {
                    if c.pending > 0 && c.next(c.shown).is_some() {
                        c.shown = c.next(c.shown).unwrap_or(c.shown);
                        c.pending -= 1;
                    } else if c.pending < 0 && c.prev(c.shown).is_some() {
                        c.shown = c.prev(c.shown).unwrap_or(c.shown);
                        c.pending += 1;
                    } else {
                        break;
                    }
                }
                found_end = false;
            }
            let c = &self.compl;
            let hidden = !c.orig_at(c.shown)
                && self
                    .leader_for(c.shown)
                    .is_some_and(|l| !c.equal(c.shown, &l))
                && !(self.cot_fuzzy() && c.list[c.shown].score.is_some());
            if hidden {
                todo += 1;
            } else {
                // Remember a matching item.
                found_compl = Some(c.shown);
            }
            // Stop at the end of the list when we found a usable match.
            if found_end {
                if let Some(f) = found_compl {
                    self.compl.shown = f;
                    break;
                }
                // use first usable match after wrapping around
                todo = 1;
            }
        }
        0
    }

    /// `ins_compl_next`: the next match in the direction of `compl_shows_dir`, inserted when `insert_match`. Returns the number of
    /// matches, -1 when it is not known.
    fn ins_compl_next(&mut self, allow_get_expansion: bool, count: i32, insert_match: bool) -> i32 {
        let mut num_matches = -1;
        let started = self.compl.started;
        let cot = self.cot();
        let no_insert =
            cot & COT_NOINSERT != 0 || (self.compl.autocomplete && !self.ins_compl_has_preinsert());
        let preinsert = self.ins_compl_has_preinsert();
        if self.compl.list.is_empty() {
            return -1;
        }
        if self.compl.leader.is_some() && !self.compl.orig_at(self.compl.shown) && !self.cot_fuzzy()
        {
            // Update "compl_shown_match" to the actually shown match.
            self.ins_compl_update_shown_match();
        }
        if allow_get_expansion && insert_match && (!self.compl.get_longest || self.compl.used_match)
        {
            // Delete old text to be replaced.
            self.ins_compl_delete(false);
        }
        // When finding the longest common text we stick at the original text, don't let CTRL-N or CTRL-P move to the first match.
        let mut advance = count != 1 || !allow_get_expansion || !self.compl.get_longest;
        // When restarting the search don't insert the first match either.
        if std::mem::take(&mut self.compl.restarting) {
            advance = false;
        }
        // Repeat this for when <PageUp> or <PageDown> is typed.  But don't wrap around.
        if self.find_next_completion_match(allow_get_expansion, count, advance, &mut num_matches)
            == -1
        {
            return -1;
        }
        // Insert the text of the new completion, or the compl_leader.
        if !started && self.ins_compl_preinsert_longest() {
            self.ins_compl_insert_ex(true, true);
        } else if no_insert && !started && !preinsert {
            let len = self.get_compl_len();
            let orig = self.compl.orig.clone();
            self.ins_compl_insert_bytes(orig.get(len..).unwrap_or(""));
            self.compl.used_match = false;
        } else if insert_match {
            if !self.compl.get_longest || self.compl.used_match {
                // (none selected)
                let preinsert_longest =
                    self.ins_compl_preinsert_longest() && self.compl.orig_at(self.compl.shown);
                self.ins_compl_insert_ex(preinsert || preinsert_longest, preinsert_longest);
            } else {
                let len = self.get_compl_len();
                let leader = self.compl.leader.clone().unwrap_or_default();
                self.ins_compl_insert_bytes(leader.get(len..).unwrap_or(""));
            }
        } else {
            self.compl.used_match = false;
        }
        if !allow_get_expansion {
            // display the updated popup menu
            self.ins_compl_show_pum();
            // Delete old text to be replaced, since we're still searching and don't want to match ourselves!
            self.ins_compl_delete(false);
        }
        // Show the file name for the match (if any).
        if self.compl.list[self.compl.shown].fname.is_some() && !self.compl.autocomplete {
            self.ins_compl_show_filename();
        }
        // Enter will select a match when the match wasn't inserted and the popup menu is visible.
        self.compl.enter_selects = if no_insert && !started && !self.compl.orig_at(self.compl.shown)
        {
            true
        } else {
            !insert_match && self.compl.array.is_some()
        };
        num_matches
    }

    /// `ins_compl_show_filename`: show the file name for the completion match (if any). Truncate the file name to avoid a wait for
    /// return.
    fn ins_compl_show_filename(&mut self) {
        use unicode_width::{UnicodeWidthChar, UnicodeWidthStr};
        let lead = "match in file";
        let mut space = self.sc_col() as i64 - lead.width() as i64 - 2;
        if space <= 0 {
            return;
        }
        let Some(fname) = self.compl.list[self.compl.shown].fname.clone() else {
            return;
        };
        // We need the tail that fits: the text between "s" and "e" fits in "space".
        let mut s = 0;
        for (e, c) in fname.char_indices() {
            space -= c.width().unwrap_or(0) as i64;
            while space < 0 {
                let Some(sc) = fname[s..].chars().next() else {
                    break;
                };
                space += sc.width().unwrap_or(0) as i64;
                s += sc.len_utf8();
            }
            let _ = e;
        }
        let text = format!("{lead} {}{}", if s > 0 { "<" } else { "" }, &fname[s..]);
        // `msg_hist_off`: not in the history of messages.
        self.capture_msg(&text, false);
        if self.scripts.msg_silent == 0 {
            let keep = self.buf.opts.msg_history;
            self.msgs
                .show_with(super::messages::Level::Info, text, keep, false);
        }
    }

    /// `ins_compl_update_sequence_numbers`: the matches that have no number get one, counting from the nearest one that has (or
    /// from the first match).
    fn ins_compl_update_sequence_numbers(&mut self) {
        let c = &mut self.compl;
        let mut number = 0;
        // Search backwards (forwards for BACKWARD) for the first valid (!= -1) number. This should normally succeed already at the
        // first loop cycle, so it's fast!
        let step = |c: &Compl, i: usize, fwd: bool| if fwd { c.prev(i) } else { c.next(i) };
        let mut m = step(c, c.curr, c.fwd);
        while let Some(i) = m {
            if c.is_first(Some(i)) {
                break;
            }
            if c.list[i].number != -1 {
                number = c.list[i].number;
                break;
            }
            m = step(c, i, c.fwd);
        }
        // go up (down) and assign all numbers which are not assigned yet
        if let Some(i) = m {
            let mut j = step(c, i, !c.fwd);
            while let Some(k) = j {
                if c.list[k].number != -1 {
                    break;
                }
                number += 1;
                c.list[k].number = number;
                j = step(c, k, !c.fwd);
            }
        }
    }

    /// `ins_compl_show_statusmsg`: what is told after the name of the mode.
    fn ins_compl_show_statusmsg(&mut self) {
        let c = &self.compl;
        // (`edit_submode_extra` is cleared by a key of the completion, `ins_compl_prep`: a message still there stays.)
        let mut extra: Option<(String, &'static str)> = c.extra.clone();
        // we found no match if the list has only the "compl_orig_text"-entry
        if c.is_first(c.next(0)) || c.list.len() == 1 {
            let hitend = c.cont_status & CONT_ADDING != 0 && c.length > 1;
            extra = Some((
                if hitend {
                    "Hit end of paragraph"
                } else {
                    "Pattern not found"
                }
                .into(),
                "ErrorMsg",
            ));
        }
        if extra.is_none() {
            if c.orig_at(c.curr) {
                extra = Some(("Back at original".into(), "WarningMsg"));
            } else if c.cont_status & CONT_S_IPOS != 0 {
                extra = Some(("Word from other line".into(), ""));
            } else if c.next(c.curr) == c.prev(c.curr) {
                extra = Some(("The only match".into(), ""));
                self.compl.list[self.compl.curr].number = 1;
            } else {
                // Update completion sequence number when needed.
                if c.list[c.curr].number == -1 {
                    self.ins_compl_update_sequence_numbers();
                }
                let c = &self.compl;
                if c.list[c.curr].number != -1 {
                    let n = c.list[c.curr].number;
                    let text = if c.matches > 0 {
                        format!("match {n} of {}", c.matches)
                    } else {
                        format!("match {n}")
                    };
                    extra = Some((text, "Question"));
                }
            }
        }
        // Show a message about what (completion) mode we're in: with 'showmode' it is the mode line's.
        if let Some((text, _)) = &extra {
            if !self.buf.opts.showmode {
                // `msg_hist_off`: not in the history of messages.
                self.capture_msg(text, false);
                if self.scripts.msg_silent == 0 {
                    let keep = self.buf.opts.msg_history;
                    self.msgs
                        .show_with(super::messages::Level::Info, text.clone(), keep, false);
                }
            }
        } else {
            // `msg_clr_cmdline`: necessary for "noshowmode"
            self.msgs.clear();
        }
        self.compl.extra = extra;
    }

    /// `ins_compl_has_autocomplete`: 'autocomplete' of the buffer, else the global one.
    pub(super) fn has_autocomplete(&self) -> bool {
        self.buf
            .opts
            .local_autocomplete
            .unwrap_or(self.global_opts.autocomplete)
    }

    /// `ins_compl_enable_autocomplete`
    fn ins_compl_enable_autocomplete(&mut self) {
        self.compl.autocomplete = true;
        self.compl.get_longest = false;
    }

    /// `MAY_TRIGGER_AUTOCOMPLETE` and `TRIGGER_AUTOCOMPLETE` of `edit.c`: with 'autocomplete' and no key waiting, a typed printable char
    /// (`typed`), or the printable char before the cursor after a deletion or at the start of Insert mode, starts a completion.
    pub(super) fn may_trigger_autocomplete(&mut self, typed: Option<char>) {
        // (rim has no completion in Replace mode)
        if self.mode != Mode::Insert
            || self.replacing.is_some()
            || !self.has_autocomplete()
            || self.char_avail()
        {
            return;
        }
        let c = match typed {
            Some(c) => c,
            None => {
                let line = self.compl_cur_line();
                let Some(c) = line[..self.compl_cur_byte().min(line.len())]
                    .chars()
                    .next_back()
                else {
                    return;
                };
                c
            }
        };
        if !isprintc(c) {
            return;
        }
        self.ins_compl_enable_autocomplete();
        // (`insert_do_complete` with the char as the key.)
        self.insert_do_complete(KeyEvent::from(KeyCode::Char(c)));
    }

    /// `ins_complete`: Do Insert mode completion for the key `key` (Ctrl+N or Ctrl+P). False when it failed.
    fn ins_complete(&mut self, key: KeyEvent, enable_pum: bool) -> bool {
        // (no wait of 'autocompletedelay' for the keys that move in the matches)
        self.compl.ac_delay_off = self.compl.started
            && self.compl.mode == Cx::Normal
            && (ctrl_key(key, 'n')
                || ctrl_key(key, 'p')
                || ctrl_key(key, 'r')
                || self.ins_compl_pum_key(key));
        // `ins_compl_use_match`: the keys of the menu only select the match.
        let (count, insert) = (self.ins_compl_key2count(key), !self.ins_compl_pum_key(key));
        self.ins_complete_dir(Self::ins_compl_key2dir(key), insert, count, enable_pum)
    }

    /// `ins_complete` for a direction: with `insert_match` the match is put in the text (the keys Up and Down only select it).
    fn ins_complete_dir(
        &mut self,
        fwd: bool,
        insert_match: bool,
        count: i32,
        enable_pum: bool,
    ) -> bool {
        self.compl.fwd = fwd;
        if !self.compl.started {
            if !self.ins_compl_start() {
                return false;
            }
        } else if insert_match {
            self.compl_stop_arrow();
        }
        self.compl.shown = self.compl.curr;
        self.compl.shows_fwd = self.compl.fwd;
        self.compl.num_bests = 0;
        let delay = self.global_opts.autocompletedelay;
        let start_tv = (self.compl.autocomplete && delay > 0 && !self.compl.ac_delay_off)
            .then(std::time::Instant::now);
        // Find next match (and following matches).
        self.validate_cursor();
        let saved_view = (self.win.wrow, self.win.left);
        let n = self.ins_compl_next(true, count, insert_match);
        if n > 1 {
            // all matches have been found
            self.compl.matches = n;
        }
        self.compl.curr = self.compl.shown;
        self.compl.fwd = self.compl.shows_fwd;
        // we found no match if the list has only the "compl_orig_text"-entry
        let c = &mut self.compl;
        if c.is_first(c.next(0)) || c.list.len() == 1 {
            // remove N_ADDS flag, so next ^X<> won't try to go to ADDING mode, because we couldn't expand anything at first place,
            // but if we used ^P, ^N, ^X^I or ^X^D we might want to add-expand a single-char-word (such as M in M'exico) if not tried
            // already.  -- Acevedo
            if c.length > 1
                || c.cont_status & CONT_ADDING != 0
                || !matches!(c.mode, Cx::Normal | Cx::PathPatterns | Cx::PathDefines)
            {
                c.cont_status &= !CONT_N_ADDS;
            }
        }
        if c.list[c.curr].flags & CP_CONT_S_IPOS != 0 {
            c.cont_status |= CONT_S_IPOS;
        } else {
            c.cont_status &= !CONT_S_IPOS;
        }
        // we found no match if the list has only the "compl_orig_text"-entry
        if !self.buf.opts.shortmess('c') && !self.compl.autocomplete {
            self.ins_compl_show_statusmsg();
        }
        if !self.buf.opts.shortmess('C') && !self.compl.autocomplete {
            // End the "Scanning..." progress-msg. ins_compl_show_statusmsg() already reported the result.
            self.compl_progress_end();
        }
        // Wait for the autocompletion delay to expire: a key that comes first restarts the search.
        let c = &self.compl;
        let no_matches_found = c.is_first(c.next(0)) || c.list.len() == 1;
        if let Some(t0) = start_tv
            && !no_matches_found
        {
            let left = std::time::Duration::from_millis(delay as u64).saturating_sub(t0.elapsed());
            if !left.is_zero() && self.wait_for_input(left) {
                if self.ins_compl_preinsert_effect() {
                    // Remove pre-inserted text
                    self.ins_compl_delete(false);
                    self.compl.ins_end_col = self.compl.col;
                }
                self.ins_compl_restart();
                self.compl.interrupted = true;
            }
        }
        // Show the popup menu, unless we got interrupted.
        if enable_pum && !self.compl.interrupted {
            self.show_pum(saved_view);
        }
        self.compl.was_interrupted = self.compl.interrupted;
        self.compl.interrupted = false;
        true
    }

    /// `show_pum`: the menu is removed first when the cursor moved or the window scrolled, so that it is made again for the new place.
    fn show_pum(&mut self, prev: (isize, usize)) {
        self.validate_cursor();
        if (self.win.wrow, self.win.left) != prev {
            self.ins_compl_del_pum();
        }
        self.ins_compl_show_pum();
        self.validate_cursor();
    }

    /// `pum_enough_matches`: two or more matches (one with 'completeopt' `menuone`) to show.
    fn pum_enough_matches(&self) -> bool {
        let c = &self.compl;
        let i = c
            .list
            .iter()
            .filter(|m| m.flags & CP_ORIGINAL_TEXT == 0)
            .take(2)
            .count();
        if self.cot() & COT_MENUONE != 0 || self.compl.autocomplete {
            i >= 1
        } else {
            i >= 2
        }
    }

    /// `ins_compl_build_pum`: the items of the pop-up menu; the index of the shown match in it, -1 when there is none.
    fn ins_compl_build_pum(&mut self) -> i32 {
        // If it's user complete function and refresh_always, do not use "compl_leader" as prefix filter.
        if self.ins_compl_need_restart() {
            self.compl.leader = None;
        }
        let no_select = self.cot() & COT_NOSELECT != 0
            || (self.compl.autocomplete && !self.ins_compl_has_preinsert());
        let fz = self.cot_fuzzy();
        let p_inf = self.global_opts.infercase;
        let (ic, scs) = (self.buf.opts.ignorecase, self.buf.opts.smartcase);
        let leaders: Vec<Option<String>> = (0..self.compl.list.len())
            .map(|i| self.leader_for(i))
            .collect();
        let c = &mut self.compl;
        let mut array = Vec::new();
        let is_cpt = !c.sources.is_empty();
        let mut match_count = vec![0i64; c.sources.len()];
        // If the current match is the original text don't find the first match after it, don't highlight anything.
        let mut shown_match_ok = c.orig_at(c.shown);
        if c.leader.as_deref() == Some(c.orig.as_str()) && !shown_match_ok {
            c.shown = if no_select { 0 } else { c.next(0).unwrap_or(0) };
        }
        let mut did_find_shown_match = false;
        let mut shown_compl: Option<usize> = None;
        let mut cur = -1;
        let mut i = 0;
        for idx in 0..c.list.len() {
            c.list[idx].in_array = false;
            let leader = leaders[idx].clone();
            // Apply 'smartcase' behavior during normal mode.
            if c.mode == Cx::Normal
                && !p_inf
                && leader
                    .as_deref()
                    .is_some_and(|l| !(ic && !(scs && has_upper(l))))
                && !fz
            {
                c.list[idx].flags &= !CP_ICASE;
            }
            // Limit number of items from each source if max_items is set.
            let src = c.list[idx].src;
            let limited = |c: &Compl, count: &mut Vec<i64>| {
                if c.shows_fwd
                    && src >= 0
                    && is_cpt
                    && let Some(n) = count.get_mut(src as usize)
                {
                    *n += 1;
                    let max = c.sources[src as usize].max_matches;
                    return max > 0 && *n > max;
                }
                false
            };
            if !c.orig_at(idx)
                && (leader.as_deref().is_none_or(|l| c.equal(idx, l))
                    || (fz && c.list[idx].score.is_some()))
                && !limited(c, &mut match_count)
            {
                array.push(idx);
                c.list[idx].in_array = true;
                if fz {
                    if i == 0 {
                        shown_compl = Some(idx);
                    }
                    if !shown_match_ok && idx == c.shown {
                        cur = i;
                        shown_match_ok = true;
                    }
                } else if !shown_match_ok {
                    if idx == c.shown || did_find_shown_match {
                        // This item is the shown match or this is the first displayed item after the shown match.
                        c.shown = idx;
                        did_find_shown_match = true;
                        shown_match_ok = true;
                    } else {
                        // Remember this displayed match for when the shown match is just below it.
                        shown_compl = Some(idx);
                    }
                    cur = i;
                }
                i += 1;
            }
            if idx == c.shown && !fz {
                did_find_shown_match = true;
                // When the original text is the shown match don't set compl_shown_match.
                if c.orig_at(idx) {
                    shown_match_ok = true;
                }
                if !shown_match_ok && let Some(s) = shown_compl {
                    // The shown match isn't displayed, set it to the previously displayed match.
                    c.shown = s;
                    shown_match_ok = true;
                }
            }
        }
        if array.is_empty() {
            return -1;
        }
        if fz
            && !no_select
            && !shown_match_ok
            && let Some(sc) = shown_compl
        {
            c.shown = sc;
            shown_match_ok = true;
            cur = 0;
        }
        c.array = Some(array);
        if !shown_match_ok {
            // no displayed match at all
            cur = -1;
        }
        cur
    }

    /// `ins_compl_show_pum`: the pop-up menu for the list of matches; the shown match is one that is in it.
    fn ins_compl_show_pum(&mut self) {
        if !self.pum_wanted() || !self.pum_enough_matches() {
            return;
        }
        let cur = if self.compl.array.is_none() {
            // Need to build the popup menu list.
            self.ins_compl_build_pum()
        } else {
            // popup menu already exists, only need to find the current item.
            self.compl
                .array
                .as_ref()
                .and_then(|a| a.iter().position(|&i| i == self.compl.shown))
                .map_or(-1, |p| p as i32)
        };
        let Some(array) = self.compl.array.clone() else {
            if self.compl.started {
                self.trigger_complete_changed_event(cur);
            }
            return;
        };
        self.compl.selected = cur;
        let items = array
            .iter()
            .map(|&i| {
                let m = &self.compl.list[i];
                PumItem {
                    text: m.abbr.clone().unwrap_or_else(|| m.str.clone()),
                    kind: m.kind.clone(),
                    extra: m.menu.clone().or_else(|| m.fname.clone()),
                    info: m.info.clone(),
                    abbr_hl: m.abbr_hl.clone(),
                    kind_hl: m.kind_hl.clone(),
                }
            })
            .collect();
        let col = self.compl.col;
        self.pum_display(items, cur, col);
        // After adding leader, set the current match to shown match.
        if self.compl.started && self.compl.curr != self.compl.shown {
            self.compl.curr = self.compl.shown;
        }
        self.trigger_complete_changed_event(cur);
    }

    /// `trigger_complete_changed_event`: `CompleteChanged` with `v:event` telling the item `cur` and the menu.
    fn trigger_complete_changed_event(&mut self, cur: i32) {
        if self.compl.changed_recursive || !self.au.has_event(auevents::EVENT_COMPLETECHANGED) {
            return;
        }
        let item = if cur < 0 {
            Vec::new()
        } else {
            self.ins_compl_dict(self.compl.curr)
        };
        let mut d = super::script::value::DictMap::new();
        for (k, v) in item {
            d.insert(k.into(), v);
        }
        let mut items = vec![("completed_item", Value::dict(d))];
        items.extend(self.pum_event_info());
        self.compl.changed_recursive = true;
        self.scripts.textlock += 1;
        self.with_v_event(items, |e| {
            let id = e.buf.id;
            e.apply_autocmds(auevents::EVENT_COMPLETECHANGED, None, None, false, Some(id));
        });
        self.scripts.textlock -= 1;
        self.compl.changed_recursive = false;
    }

    /// `ins_compl_set_original_text`: the first match, the original text, is `s`.
    fn ins_compl_set_original_text(&mut self, s: &str) {
        let c = &mut self.compl;
        // `find_original_text_match`: the first item, or the last one for backward completion.
        if let Some(i) = [0, c.list.len().saturating_sub(1)]
            .into_iter()
            .find(|&i| !c.list.is_empty() && c.orig_at(i))
        {
            c.list[i].str = s.to_string();
        }
    }

    /// `ins_compl_new_leader`: after changing "compl_leader" the matches that start with it are shown.
    fn ins_compl_new_leader(&mut self) {
        self.ins_compl_del_pum();
        self.ins_compl_delete(true);
        let len = self.get_compl_len();
        let leader = self.compl.leader.clone().unwrap_or_default();
        self.ins_compl_insert_bytes(leader.get(len..).unwrap_or(""));
        self.compl.used_match = false;
        let saved_view = (self.win.wrow, self.win.left);
        if self.compl.started {
            self.ins_compl_set_original_text(&leader);
            if self.is_cpt_func_refresh_always() {
                self.cpt_compl_refresh();
            }
            if self.cot_fuzzy() {
                self.ins_compl_fuzzy_sort();
            }
        } else {
            // Matches were cleared, need to search for them now. Set "compl_restarting" to avoid that the first match is inserted.
            self.compl.restarting = true;
            if self.has_autocomplete() {
                self.ins_compl_enable_autocomplete();
            } else {
                self.compl.autocomplete = false;
            }
            let key = KeyEvent::new(KeyCode::Char('n'), KeyModifiers::CONTROL);
            if !self.ins_complete(key, false) {
                self.compl.cont_status = 0;
            }
            self.compl.restarting = false;
        }
        self.compl.enter_selects = !self.compl.used_match && self.compl.selected != -1;
        // Show the popup menu with a different set of matches.  With 'autocompletedelay' the menu is already visible here, so update it
        // immediately rather than re-arming the delay, like a zero delay does.
        if !self.compl.interrupted {
            self.show_pum(saved_view);
        }
        // Don't let Enter select the original text when there is no popup menu.
        if self.compl.array.is_none() {
            self.compl.enter_selects = false;
        } else if self.ins_compl_has_preinsert()
            && !self.compl.leader.as_deref().unwrap_or("").is_empty()
        {
            self.ins_compl_insert(true);
        } else if self.compl.started
            && self.ins_compl_preinsert_longest()
            && !self.compl.leader.as_deref().unwrap_or("").is_empty()
            && !self.ins_compl_preinsert_effect()
        {
            self.ins_compl_insert_ex(true, true);
        }
        // Don't let Enter select when use user function and refresh_always is set
        if matches!(self.compl.mode, Cx::Function | Cx::Omni) && self.compl.refresh_always {
            self.compl.enter_selects = false;
        }
    }

    /// `ins_compl_bs`: delete one character before the cursor and show the subset of the matches that match the word that is now
    /// before the cursor. True when the Backspace is to be done as always (the whole word was deleted).
    fn ins_compl_bs(&mut self) -> bool {
        if self.ins_compl_preinsert_effect() {
            self.ins_compl_delete(false);
        }
        let line = self.compl_cur_line();
        let cur = self.compl_cur_byte();
        let p_off = line[..cur].char_indices().next_back().map_or(0, |(i, _)| i);
        let (col, length) = (self.compl.col as i64, self.compl.length as i64);
        // Stop completion when the whole word was deleted. Respect the 'backspace' option.
        if (p_off as i64) - col < 0
            || ((p_off as i64) - col == 0 && self.compl.mode != Cx::Omni)
            || self.compl.mode == Cx::Eval
            || (!self.buf.opts.can_bs("start") && (p_off as i64) - col - length < 0)
        {
            return true;
        }
        // Deleted more than what was used to find matches or didn't finish finding all matches: need to look for matches all over again.
        if cur <= self.compl.col + self.compl.length || self.ins_compl_need_restart() {
            self.ins_compl_restart();
        }
        let line = self.compl_cur_line();
        self.compl.leader = Some(line[self.compl.col..p_off].to_string());
        // Clear selection if a menu item is currently selected in autocompletion
        if self.compl.autocomplete && !self.compl.list.is_empty() && !self.ins_compl_has_preinsert()
        {
            self.compl.shown = 0;
        }
        self.ins_compl_new_leader();
        if !self.compl.list.is_empty() {
            // Make sure current match is not a hidden item.
            self.compl.curr = self.compl.shown;
        }
        false
    }

    /// `ins_compl_addleader`: one character is added to the leader. It may reduce the number of matches.
    fn ins_compl_addleader(&mut self, c: char) {
        if self.ins_compl_preinsert_effect() {
            self.ins_compl_delete(false);
        }
        self.compl_stop_arrow();
        if self.replacing.is_some() {
            self.replace_char(c);
        } else {
            self.insert(c.encode_utf8(&mut [0; 4]));
        }
        // If we didn't complete finding matches we must search again.
        if self.ins_compl_need_restart() {
            self.ins_compl_restart();
        }
        let line = self.compl_cur_line();
        let cur = self.compl_cur_byte();
        self.compl.leader = Some(line[self.compl.col..cur].to_string());
        self.ins_compl_new_leader();
    }

    /// `ins_compl_addfrommatch`: one character of the shown match is added to the leader (Ctrl+L).
    fn ins_compl_addfrommatch(&mut self) {
        let len = self.get_compl_len();
        let c = &self.compl;
        let mut s = c.list[c.shown].str.clone();
        if s.len() <= len {
            // the match is too short: when still at the original match use the first entry that matches the leader
            if !c.orig_at(c.shown) {
                return;
            }
            let mut found = None;
            let mut m = c.next(c.shown);
            while let Some(i) = m {
                if c.is_first(Some(i)) {
                    break;
                }
                if c.leader.as_deref().is_none_or(|l| c.equal(i, l)) {
                    found = Some(c.list[i].str.clone());
                    break;
                }
                m = c.next(i);
            }
            match found {
                Some(f) if f.len() > len => s = f,
                _ => return,
            }
        }
        if let Some(ch) = s[len..].chars().next() {
            self.ins_compl_addleader(ch);
        }
    }

    /// `ins_compl_accept_char`: the char is part of the item that is completed.
    fn ins_compl_accept_char(&self, c: char) -> bool {
        if self.compl.autocomplete && self.compl.from_nonkeyword {
            return false;
        }
        let m = self.compl.mode;
        if m.want_ident() {
            // When expanding an identifier only accept identifier chars.
            return (c as u32) < 0x100
                && (c.is_ascii_alphanumeric() || c == '_' || c as u32 >= 192);
        }
        match m {
            // When expanding file name only accept file name chars. But not path separators, so that "proto/<Tab>" expands files in
            // "proto", not "proto/" as a whole
            Cx::Files => {
                let tab =
                    super::script::isfname_table(&self.buf.opts.isfname).unwrap_or([false; 256]);
                (c as u32 >= 0x100 || tab[c as usize]) && c != '/'
            }
            // Command line and Omni completion can work with just about any printable character, but do stop at white space.
            Cx::Cmdline | Cx::CmdlineCtrlX | Cx::Omni => isprintc(c) && c != ' ' && c != '\t',
            // For while line completion a space can be part of the line.
            Cx::WholeLine => isprintc(c),
            _ => iswordc(c, &self.buf.opts.kw),
        }
    }

    /// `ins_ctrl_x`: Ctrl+X typed in Insert mode: the key after it says the mode.
    fn ins_ctrl_x(&mut self) {
        let c = &mut self.compl;
        if !c.mode.cmdline() {
            // if the next ^X<> won't ADD nothing, then reset compl_cont_status
            if c.cont_status & CONT_N_ADDS != 0 {
                c.cont_status |= CONT_INTRPT;
            } else {
                c.cont_status = 0;
            }
            // We're not sure which CTRL-X mode it will be yet
            c.mode = Cx::NotDefinedYet;
            c.submode = Cx::NotDefinedYet.msg().map(str::to_string);
            c.submode_pre = false;
        } else {
            // CTRL-X in CTRL-X CTRL-V mode behaves differently to make CTRL-X CTRL-V look like CTRL-N
            c.mode = Cx::CmdlineCtrlX;
        }
        self.may_trigger_modechanged();
    }

    /// `vim_is_ctrl_x_key`: the key goes to or keeps the completion in the mode of Ctrl+X it is in.
    fn vim_is_ctrl_x_key(&self, key: KeyEvent) -> bool {
        let c = cchar(key);
        let m = self.compl.mode;
        // Always allow ^R - let its results then be checked
        if c == Some('\x12') && m != Cx::Register {
            return true;
        }
        // Accept <PageUp> and <PageDown> if the popup menu is visible.
        if self.ins_compl_pum_key(key) {
            return true;
        }
        let Some(c) = c else { return false };
        let keys: &str = match m {
            Cx::Normal => "\x0e\x10\x18",
            Cx::NotDefinedYet | Cx::CmdlineCtrlX => {
                "\x18\x19\x05\x0c\x06\x1d\x09\x04\x10\x0e\x14\x16\x11\x15\x0f\x13\x0bs\x1a\x12"
            }
            Cx::Scroll => "\x19\x05",
            Cx::WholeLine => "\x0c\x10\x0e",
            Cx::Files => "\x06\x10\x0e",
            Cx::Dictionary => "\x0b\x10\x0e",
            Cx::Thesaurus => "\x14\x10\x0e",
            Cx::Tags => "\x1d\x10\x0e",
            Cx::PathPatterns | Cx::Eval => "\x10\x0e",
            Cx::PathDefines => "\x04\x10\x0e",
            Cx::Cmdline => "\x16\x11\x10\x0e\x18",
            Cx::Function => "\x15\x10\x0e",
            Cx::Omni => "\x0f\x10\x0e",
            Cx::Spell => "\x13\x10\x0e",
            Cx::Register => "\x12\x10\x0e",
            Cx::Finished => "",
        };
        keys.contains(c)
    }

    /// `check_compl_option`: 'dictionary' (`dict`) or 'thesaurus' can be used. rim has neither: the mode ends with an error.
    // shortcut: no 'spell' in rim: an empty 'dictionary' is never "spell", when rim gets spelling.
    fn check_compl_option(&mut self, dict: bool) -> bool {
        let (b, g) = (&self.buf.opts, &self.global_opts);
        let empty = if dict {
            b.local_dictionary.is_empty() && g.dictionary.is_empty()
        } else {
            b.local_thesaurus.is_empty()
                && g.thesaurus.is_empty()
                && b.local_thesaurusfunc.is_empty()
                && g.thesaurusfunc.is_empty()
        };
        if !empty {
            return true;
        }
        self.compl.mode = Cx::Normal;
        self.compl.submode = None;
        self.error(
            if dict {
                "'dictionary' option is empty"
            } else {
                "'thesaurus' option is empty"
            }
            .to_string(),
        );
        // (Neovim waits two seconds then, `msg_delay`.)
        self.vim_beep("complete");
        false
    }

    /// `set_ctrl_x_mode`: the key after Ctrl+X says the mode; true when it is not to be inserted (Ctrl+Z).
    fn set_ctrl_x_mode(&mut self, key: KeyEvent) -> bool {
        let mut retval = false;
        let c = cchar(key).unwrap_or('\0');
        let cm = &mut self.compl;
        let mode = match c {
            // scroll the window one line up or down
            '\x05' | '\x19' => {
                cm.submode = Some(" (insert) Scroll (^E/^Y)".into());
                cm.submode_pre = false;
                Cx::Scroll
            }
            '\x0c' => Cx::WholeLine,
            '\x06' => Cx::Files,
            '\x0b' => Cx::Dictionary,
            // When CTRL-R is followed by '=', don't trigger register completion. This allows expressions like <C-R>=func()<CR> to work
            // normally
            '\x12'
                if self
                    .peek_key
                    .or_else(|| self.tb.front().and_then(|t| t.ev))
                    .is_some_and(|k| {
                        k.code == KeyCode::Char('=') && !k.modifiers.contains(KeyModifiers::CONTROL)
                    }) =>
            {
                return false;
            }
            '\x12' => Cx::Register,
            '\x14' => Cx::Thesaurus,
            '\x15' => Cx::Function,
            '\x0f' => Cx::Omni,
            's' | '\x13' => Cx::Spell,
            '\x1d' => Cx::Tags,
            '\x09' => Cx::PathPatterns,
            '\x04' => Cx::PathDefines,
            '\x16' | '\x11' => Cx::Cmdline,
            // stop completion
            '\x1a' => {
                cm.submode = None;
                retval = true;
                Cx::Normal
            }
            _ => {
                if matches!(c, '\x10' | '\x0e') {
                    // ^X^P means LOCAL expansion if nothing interrupted (eg we just started ^X mode, or there were enough ^X's to cancel
                    // the previous mode, say ^X^F^X^X^P or ^P^X^X^X^P, see below) do normal expansion when interrupting a different mode
                    // (say ^X^F^X^P or ^P^X^X^P, see below) nothing changes if interrupting mode 0, (eg, the flag doesn't change when
                    // going to ADDING mode  -- Acevedo
                    if cm.cont_status & CONT_INTRPT == 0 {
                        cm.cont_status |= CONT_LOCAL;
                    } else if cm.cont_mode != Cx::Normal {
                        cm.cont_status &= !CONT_LOCAL;
                    }
                }
                // If we have typed at least 2 ^X's... for modes != 0, we set compl_cont_status = 0 (eg, as if we had just started ^X
                // mode). For mode 0, we set "compl_cont_mode" to an impossible value, in both cases ^X^X can be used to restart the same
                // mode (avoiding ADDING mode).
                if c == '\x18' {
                    if cm.cont_mode != Cx::Normal {
                        cm.cont_status = 0;
                    } else {
                        cm.cont_mode = Cx::NotDefinedYet;
                    }
                }
                cm.submode = None;
                Cx::Normal
            }
        };
        self.compl.mode = mode;
        retval
    }

    /// `ins_compl_stop`: the completion is over; true when the key is not to be inserted. `prev_mode`: the mode when the key came.
    fn ins_compl_stop(&mut self, key: KeyEvent, prev_mode: Cx, mut retval: bool) -> bool {
        let ctrl_e = ctrl_key(key, 'e');
        // Remove pre-inserted text when present.
        if self.ins_compl_preinsert_effect() {
            self.ins_compl_delete(false);
        }
        // Get here when we have finished typing a sequence of ^N and ^P or other completion characters in CTRL-X mode. Free up
        // memory that was used, and make sure we can redo the insert.
        if !self.compl.list.is_empty() || self.compl.leader.is_some() || ctrl_e {
            // When using the longest match, edited the match or used CTRL-E then don't use the current match.
            let ptr =
                (!self.compl.list.is_empty() && self.compl.used_match && !ctrl_e).then(|| {
                    self.compl.list[self.compl.curr].str[self.ins_compl_skip(self.compl.curr)..]
                        .to_string()
                });
            self.ins_compl_fix_redo_buf_for_leader(ptr.as_deref());
        }
        let want_cindent = self.can_cindent && self.cindent_on();
        if self.compl.mode == Cx::WholeLine && want_cindent {
            self.do_c_expr_indent();
        }
        let want_cindent = want_cindent && self.compl.mode != Cx::WholeLine;
        let mut word: Option<String> = None;
        // If the popup menu is displayed pressing CTRL-Y means accepting the selection without inserting anything. When
        // compl_enter_selects is set the Enter key does the same.
        let accept = ctrl_key(key, 'y')
            || (self.compl.enter_selects && (key.code == KeyCode::Enter || ctrl_key(key, 'j')));
        if accept && self.pum_visible() {
            word = Some(self.compl.list[self.compl.shown].str.clone());
            retval = true;
        }
        // When a match was inserted but the pop-up menu was never displayed (eg: only one match with 'completeopt' "menu" without
        // "menuone"), the user had no opportunity to explicitly accept or dismiss it, so treat this as an implicit accept.
        if word.is_none()
            && !ctrl_e
            && self.compl.used_match
            && self.compl.array.is_none()
            && !self.compl.list.is_empty()
        {
            word = Some(self.compl.list[self.compl.curr].str.clone());
        }
        // CTRL-E means completion is Ended, go back to the typed text.
        if ctrl_e {
            self.ins_compl_delete(false);
            let p = if let Some(l) = self.compl.leader.clone() {
                Some(l)
            } else if !self.compl.list.is_empty() {
                Some(self.compl.orig.clone())
            } else {
                None
            };
            if let Some(p) = p {
                let len = self.get_compl_len();
                if p.len() > len {
                    self.ins_compl_insert_bytes(&p[len..]);
                }
            }
            retval = true;
        }
        self.auto_format(false, true);
        // Trigger the CompleteDonePre event to give scripts a chance to act upon the completion before clearing the info, and
        // restore ctrl_x_mode, so that complete_info() can be used.
        self.compl.mode = prev_mode;
        self.ins_apply_autocmds(auevents::EVENT_COMPLETEDONEPRE);
        self.ins_compl_free();
        self.compl.started = false;
        self.compl.matches = 0;
        if !self.buf.opts.shortmess('c') {
            // `msg_clr_cmdline`: necessary for "noshowmode"
            self.msgs.clear();
        }
        self.compl.mode = Cx::Normal;
        self.compl.enter_selects = false;
        self.compl.submode = None;
        self.compl.autocomplete = false;
        self.compl.from_nonkeyword = false;
        self.compl.num_bests = 0;
        self.compl.extra = None;
        self.compl.ins_end_col = 0;
        if want_cindent {
            let cino = self.cino();
            if self.in_cinkeys(0x103, b' ', self.inindent(), &cino) {
                self.do_c_expr_indent();
            }
        }
        // Trigger the CompleteDone event to give scripts a chance to act upon the end of completion.
        self.do_autocmd_completedone(key, prev_mode, word.as_deref());
        retval
    }

    /// `do_autocmd_completedone`: `CompleteDone` with `v:event` telling the word, the mode and why the completion ended.
    fn do_autocmd_completedone(&mut self, key: KeyEvent, mode: Cx, word: Option<&str>) {
        if !self.au.has_event(auevents::EVENT_COMPLETEDONE) {
            return;
        }
        let reason = if ctrl_key(key, 'y') || word.is_some() {
            "accept"
        } else if ctrl_key(key, 'e') {
            "cancel"
        } else {
            "discard"
        };
        let items = vec![
            ("complete_word", Value::Str(word.unwrap_or("").into())),
            ("complete_type", Value::Str(mode.name().into())),
            ("reason", Value::Str(reason.into())),
        ];
        self.with_v_event(items, |e| {
            e.ins_apply_autocmds(auevents::EVENT_COMPLETEDONE);
        });
    }

    /// `ins_compl_prep`: Prepare for Insert mode completion, or stop it. Called just after typing a key in Insert mode. True when
    /// the key is not to be inserted.
    fn ins_compl_prep(&mut self, key: KeyEvent) -> bool {
        let mut retval = false;
        let prev_mode = self.compl.mode;
        // Forget any previous 'special' messages if this is actually a ^X mode key - bar ^R, in which case we wait to see what it
        // gives us.
        if !ctrl_key(key, 'r') && self.vim_is_ctrl_x_key(key) {
            self.compl.extra = None;
        }
        if self.compl.mode == Cx::CmdlineCtrlX && !ctrl_key(key, 'x') {
            if ctrl_key(key, 'v')
                || ctrl_key(key, 'q')
                || ctrl_key(key, 'z')
                || self.ins_compl_pum_key(key)
                || !self.vim_is_ctrl_x_key(key)
            {
                // Not starting another completion mode.
                self.compl.mode = Cx::Cmdline;
                // CTRL-X CTRL-Z should stop completion without inserting anything
                if ctrl_key(key, 'z') {
                    retval = true;
                }
            } else {
                self.compl.mode = Cx::Cmdline;
                // Other CTRL-X keys first stop completion, then start another completion mode.
                self.ins_compl_prep(KeyEvent::from(KeyCode::Char(' ')));
                self.compl.mode = Cx::NotDefinedYet;
            }
        }
        // Set "compl_get_longest" when finding the first matches.
        let m = self.compl.mode;
        if m == Cx::NotDefinedYet || (m == Cx::Normal && !self.compl.started) {
            self.compl.get_longest = self.cot() & COT_LONGEST != 0;
            self.compl.used_match = true;
        }
        if m == Cx::NotDefinedYet {
            // We have just typed CTRL-X and aren't quite sure which CTRL-X mode it will be yet.  Now we decide.
            retval = self.set_ctrl_x_mode(key);
        } else if m != Cx::Normal {
            // We're already in CTRL-X mode, do we stay in it?
            if !self.vim_is_ctrl_x_key(key) {
                self.compl.mode = if m == Cx::Scroll {
                    Cx::Normal
                } else {
                    Cx::Finished
                };
                self.compl.submode = None;
            }
        }
        let m = self.compl.mode;
        if self.compl.started || m == Cx::Finished {
            // Show error message from attempted keyword completion (probably 'Pattern not found') until another key is hit, then go
            // back to showing what mode we are in.
            let n_or_p = ctrl_key(key, 'n') || ctrl_key(key, 'p');
            if (m == Cx::Normal && !n_or_p && !ctrl_key(key, 'r') && !self.ins_compl_pum_key(key))
                || m == Cx::Finished
            {
                retval = self.ins_compl_stop(key, prev_mode, retval);
            }
        }
        self.may_trigger_modechanged();
        // reset continue_* if we left expansion-mode, if we stay they'll be (re)set properly in ins_complete()
        if !self.vim_is_ctrl_x_key(key) {
            self.compl.cont_status = 0;
            self.compl.cont_mode = Cx::Normal;
        }
        retval
    }

    /// `option_set_callback_func`: the Funcref a value of 'completefunc' or 'omnifunc' stands for (none for an empty one); a lambda, a
    /// `function()` or a `funcref()` is evaluated now, anything else is the name of a function. `Err` when it is no function.
    pub(super) fn option_set_callback_func(&mut self, val: &str) -> Result<Option<Value>, ()> {
        if val.is_empty() {
            return Ok(None);
        }
        let tv = if val.starts_with('{')
            || val.starts_with("function(")
            || val.starts_with("funcref(")
        {
            // Lambda expression or a funcref
            match self.eval(val) {
                Ok(v) => v,
                Err(m) => {
                    self.error(m);
                    return Err(());
                }
            }
        } else {
            // treat everything else as a function name string
            Value::Str(val.into())
        };
        // `callback_from_typval`: a partial, a Funcref, or a name that does not start with a digit (`s:` and `<SID>` are the script's
        // that sets the option, `get_scriptlocal_funcname`); none (`v:null`, 0, an empty name) is no function either.
        match &tv {
            Value::Partial(_) => Ok(Some(tv)),
            Value::Func(n) if !n.is_empty() => Ok(Some(tv)),
            Value::Str(s) if s.starts_with(|c: char| c.is_ascii_digit()) => {
                self.error("E921: Invalid callback argument".to_string());
                Err(())
            }
            Value::Str(s) if !s.is_empty() => {
                let lead = if s.starts_with("s:") {
                    2
                } else if s.starts_with("<SID>") {
                    5
                } else {
                    0
                };
                if lead == 0 {
                    return Ok(Some(tv));
                }
                if self.scripts.cur == 0 {
                    self.error("E81: Using <SID> not in a script context".to_string());
                    return Ok(Some(tv));
                }
                Ok(Some(Value::Str(
                    format!("<SNR>{}_{}", self.scripts.cur, &s[lead..]).into(),
                )))
            }
            Value::Func(_) | Value::Str(_) | Value::Bool(_) | Value::None | Value::Int(0) => {
                Err(())
            }
            _ => {
                self.error("E921: Invalid callback argument".to_string());
                Err(())
            }
        }
    }

    /// The value a "func" option ('completefunc', 'tagfunc'...) is stored as (0.13 `do_set_option_value` + `set_option_varp`): the
    /// value is parsed once to check it (a lambda made then is dropped) and once more to store it, and reads back from its Funcref
    /// (`opt_from_callback`): a function name as the name (`s:` as `<SNR>`), a partial or a lambda as `string()` of it.
    pub(super) fn option_set_callback_value(
        &mut self,
        val: &str,
    ) -> Result<(String, Option<Value>), ()> {
        if !val.is_empty() {
            self.option_set_callback_func(val)?;
        }
        let cb = self.option_set_callback_func(val)?;
        let text = match &cb {
            None => String::new(),
            Some(Value::Func(n) | Value::Str(n)) => n.to_string(),
            Some(v) => v.literal(),
        };
        Ok((text, cb))
    }

    /// The values of 'completefunc' and 'omnifunc', local and global, before a `:set`.
    pub(super) fn compl_funcs_save(&self) -> [String; 12] {
        let (b, g) = (&self.buf.opts, &self.global_opts);
        [
            b.completefunc.clone(),
            b.omnifunc.clone(),
            g.completefunc.clone(),
            g.omnifunc.clone(),
            b.thesaurusfunc.clone(),
            b.local_thesaurusfunc.clone(),
            g.thesaurusfunc.clone(),
            b.findfunc.clone(),
            b.local_findfunc.clone(),
            g.findfunc.clone(),
            b.tagfunc.clone(),
            g.tagfunc.clone(),
        ]
    }

    pub(super) fn compl_funcs_restore(
        &mut self,
        [bc, bo, gc, go, bt, bl, gt, bf, blf, gf, btf, gtf]: [String; 12],
    ) {
        (self.buf.opts.completefunc, self.buf.opts.omnifunc) = (bc, bo);
        (self.global_opts.completefunc, self.global_opts.omnifunc) = (gc, go);
        (
            self.buf.opts.thesaurusfunc,
            self.buf.opts.local_thesaurusfunc,
            self.global_opts.thesaurusfunc,
        ) = (bt, bl, gt);
        (
            self.buf.opts.findfunc,
            self.buf.opts.local_findfunc,
            self.global_opts.findfunc,
        ) = (bf, blf, gf);
        (self.buf.opts.tagfunc, self.global_opts.tagfunc) = (btf, gtf);
    }

    /// `did_set_completefunc`, `did_set_omnifunc`, `did_set_tagfunc`: the Funcref of the new value, for the buffer (`:setlocal`), the
    /// global value (`:setglobal`) or both (`:set`). False when a value is no function.
    pub(super) fn did_set_compl_funcs(
        &mut self,
        names: &[&str],
        scope: super::options::Scope,
    ) -> bool {
        use super::options::Scope;
        fn slot3(
            o: &mut super::options::Options,
            which: usize,
        ) -> (&mut String, &mut super::options::OptCb) {
            match which {
                0 => (&mut o.completefunc, &mut o.cfu_cb),
                1 => (&mut o.omnifunc, &mut o.ofu_cb),
                _ => (&mut o.tagfunc, &mut o.tfu_cb),
            }
        }
        for (which, name) in ["completefunc", "omnifunc", "tagfunc"]
            .into_iter()
            .enumerate()
        {
            if !names.contains(&name) {
                continue;
            }
            let val = slot3(
                if scope == Scope::Global {
                    &mut self.global_opts
                } else {
                    &mut self.buf.opts
                },
                which,
            )
            .0
            .clone();
            let Ok((text, cb)) = self.option_set_callback_value(&val) else {
                return false;
            };
            let o = if scope == Scope::Global {
                &mut self.global_opts
            } else {
                &mut self.buf.opts
            };
            *slot3(o, which).0 = text.clone();
            *slot3(o, which).1 = super::options::OptCb(cb);
            if scope == Scope::Both {
                // `set_option_varp` of the global value parses what the local one reads back: no second lambda.
                let Ok(cb) = self.option_set_callback_func(&text) else {
                    return false;
                };
                // `function('<lambda>2')` makes a Funcref in Neovim, read back as its name.
                let text = match &cb {
                    Some(Value::Func(n) | Value::Str(n)) => n.to_string(),
                    Some(Value::Partial(p))
                        if p.args.is_empty()
                            && p.dict.is_none()
                            && text.starts_with("function(") =>
                    {
                        p.name.to_string()
                    }
                    _ => text,
                };
                *slot3(&mut self.global_opts, which).0 = text;
                *slot3(&mut self.global_opts, which).1 = super::options::OptCb(cb);
            }
        }
        // `did_set_thesaurusfunc`, `did_set_findfunc`: `:setlocal` makes the buffer's Funcref, `:set` and `:setglobal` the global one
        // (`:set` drops the buffer's).
        for ffu in [false, true] {
            if !names.contains(&if ffu { "findfunc" } else { "thesaurusfunc" }) {
                continue;
            }
            let (b, g) = (&self.buf.opts, &self.global_opts);
            let val = match (scope == Scope::Local, ffu) {
                (true, false) => b.local_thesaurusfunc.clone(),
                (true, true) => b.local_findfunc.clone(),
                (false, false) => g.thesaurusfunc.clone(),
                (false, true) => g.findfunc.clone(),
            };
            let cb = self.option_set_callback_value(&val);
            fn slot(o: &mut super::options::Options, ffu: bool) -> &mut super::options::OptCb {
                if ffu { &mut o.ffu_cb } else { &mut o.tsrfu_cb }
            }
            // An invalid value leaves the old callbacks intact (0.13 checks it before storing); `:set` frees the local one.
            let Ok((text, cb)) = cb else { return false };
            if scope == Scope::Both {
                *slot(&mut self.buf.opts, ffu) = super::options::OptCb::default();
            }
            let cb = super::options::OptCb(cb);
            let (b, g) = (&mut self.buf.opts, &mut self.global_opts);
            *match (scope == Scope::Local, ffu) {
                (true, false) => &mut b.local_thesaurusfunc,
                (true, true) => &mut b.local_findfunc,
                (false, false) => &mut g.thesaurusfunc,
                (false, true) => &mut g.findfunc,
            } = text;
            if scope == Scope::Local {
                *slot(&mut self.buf.opts, ffu) = cb;
            } else {
                *slot(&mut self.global_opts, ffu) = cb;
            }
        }
        true
    }

    /// `at_ins_compl_key`: the key is one of the mode of Ctrl+X (or Ctrl+N and Ctrl+P of a local expansion): no mapping takes it.
    pub(super) fn at_ins_compl_key(&self, key: KeyEvent) -> bool {
        (self.compl.mode != Cx::Normal && self.vim_is_ctrl_x_key(key))
            || (self.compl.cont_status & CONT_LOCAL != 0
                && (ctrl_key(key, 'n') || ctrl_key(key, 'p')))
    }

    /// A key the completion takes that leaves an autoindent as it is (`ins_compl_start` keeps `did_ai`): Esc still removes it.
    pub(super) fn compl_keeps_ai(&self, key: KeyEvent) -> bool {
        self.mode == Mode::Insert
            && (ctrl_key(key, 'n')
                || ctrl_key(key, 'p')
                || ctrl_key(key, 'x')
                || self.ins_compl_pum_key(key)
                || (self.compl.mode != Cx::Normal && cchar(key).is_some_and(|c| c < ' ')))
    }

    /// `insert_do_complete`: a failed completion leaves no state for the next Ctrl+X.
    fn insert_do_complete(&mut self, key: KeyEvent) {
        if !self.ins_complete(key, true) {
            self.compl.cont_status = 0;
        }
        // (`ins_compl_start` took `did_si` and `can_si_back`.) allow smartindenting
        self.si = super::smartindent::Si {
            can: self.may_do_si(),
            ..Default::default()
        };
    }

    /// What `insert_execute` does before a key of Insert mode is handled: the keys that work on the completion. True when the key
    /// was handled.
    pub(super) fn ins_compl_key(&mut self, key: KeyEvent) -> bool {
        if self.mode != Mode::Insert {
            return false;
        }
        // A completion that the cursor left (a click, a mapping) is over: its list is not for this place.
        if self.compl.started
            && (self.win.line != self.compl.lnum || self.compl_cur_byte() < self.compl.col)
        {
            self.ins_compl_free();
            (
                self.compl.started,
                self.compl.matches,
                self.compl.enter_selects,
                self.compl.extra,
            ) = (false, 0, false, None);
        }
        // Nothing of a completion goes on and the key starts none: `ins_compl_prep` would do nothing.
        let c = &self.compl;
        if !c.started
            && c.mode == Cx::Normal
            && c.cont_status == 0
            && c.cont_mode == Cx::Normal
            && !(ctrl_key(key, 'n')
                || ctrl_key(key, 'p')
                || ctrl_key(key, 'x')
                || self.ins_compl_pum_key(key))
        {
            return false;
        }
        self.compl.key_pushed = self.insert_keys.last() == Some(&key);
        self.compl.key_in_rec = !self.replaying && self.rec.last() == Some(&key);
        // The keys of the completion are not text that is typed: not in what `.` repeats.
        let consume = |e: &mut Self| {
            if std::mem::take(&mut e.compl.key_pushed) {
                e.insert_keys.pop();
            }
            if std::mem::take(&mut e.compl.key_in_rec) {
                e.rec.pop();
            }
        };
        self.flush_held_splice();
        self.ins_batch = false;
        self.typed_batch = false;
        // Special handling of keys while the popup menu is visible or wanted and the cursor is still in the completed word.
        // Only when there is a match, skip this when no matches were found.
        if self.compl.started
            && self.compl_cur_byte() >= self.compl.col
            && self.compl.has_shown_match()
            && self.pum_wanted()
        {
            // BS: Delete one character from "compl_leader".
            if key.code == KeyCode::Backspace
                && self.compl_cur_byte() > self.compl.col
                && !self.ins_compl_bs()
            {
                consume(self);
                return true;
            }
            // When no match was selected or it was edited.
            if !self.compl.used_match {
                // CTRL-L: Add one character from the current match to "compl_leader".  Except when at the original match and there is
                // nothing to add, CTRL-L works like CTRL-P then.
                if ctrl_key(key, 'l')
                    && (!self.compl.mode.line_or_eval() || self.ins_compl_long_shown_match())
                {
                    self.ins_compl_addfrommatch();
                    consume(self);
                    return true;
                }
                // A non-white character that fits in with the current completion: Add to "compl_leader".
                if let KeyCode::Char(c) = key.code
                    && !key
                        .modifiers
                        .intersects(KeyModifiers::CONTROL | KeyModifiers::ALT)
                    && self.ins_compl_accept_char(c)
                {
                    match self.do_insert_char_pre(c) {
                        Some(s) => s.chars().for_each(|c| self.ins_compl_addleader(c)),
                        None => self.ins_compl_addleader(c),
                    }
                    consume(self);
                    return true;
                }
                // Pressing CTRL-Y selects the current match. When compl_enter_selects is set the Enter key does the same.
                if ctrl_key(key, 'y') || (self.compl.enter_selects && key.code == KeyCode::Enter) {
                    self.compl_stop_arrow();
                    self.ins_compl_delete(false);
                    // (`!ins_compl_is_match_selected()`: the original text is shown)
                    if self.ins_compl_preinsert_longest()
                        && self.compl.is_first(Some(self.compl.shown))
                    {
                        self.ins_compl_insert_ex(false, true);
                        self.ins_compl_init_get_longest();
                        consume(self);
                        return true;
                    }
                    self.ins_compl_insert(false);
                } else if matches!(cchar(key), Some(' ' | '\t' | '\n' | '\0'))
                    && self.ins_compl_preinsert_effect()
                {
                    // Delete preinserted text when typing special chars
                    self.ins_compl_delete(false);
                }
            }
        }
        // Prepare for or stop CTRL-X mode. This doesn't do completion, but it does fix up the text when finishing completion.
        self.compl.get_longest = false;
        if self.ins_compl_prep(key) {
            consume(self);
            return true;
        }
        let m = self.compl.mode;
        let c = cchar(key);
        let complete = |e: &mut Self| {
            consume(e);
            e.insert_do_complete(key);
            true
        };
        match c {
            Some('\x16' | '\x11') if m.cmdline() => complete(self),
            Some('\x0f') if m == Cx::Omni => complete(self),
            Some('\x12') if m == Cx::Register && !self.compl.started => complete(self),
            Some('\x04') if m == Cx::PathDefines => complete(self),
            Some('\x09') if m == Cx::PathPatterns => complete(self),
            Some('\x15') if m == Cx::Function => complete(self),
            Some(k @ ('\x14' | '\x0b'))
                if m == if k == '\x0b' {
                    Cx::Dictionary
                } else {
                    Cx::Thesaurus
                } =>
            {
                consume(self);
                if self.check_compl_option(k == '\x0b') {
                    self.insert_do_complete(key);
                }
                true
            }
            // Enter CTRL-X mode
            Some('\x18') => {
                consume(self);
                self.ins_ctrl_x();
                true
            }
            Some('\x1d') if m == Cx::Tags => complete(self),
            Some('\x06') if m == Cx::Files => complete(self),
            Some('s' | '\x13') if m == Cx::Spell => complete(self),
            Some('\x0c') if m != Cx::WholeLine => false,
            // if 'complete' is empty then plain ^P is no longer special, but it is under other ^X modes
            Some('\x0c' | '\x0e' | '\x10') => {
                if self.buf.opts.complete.is_empty()
                    && matches!(m, Cx::Normal | Cx::WholeLine)
                    && self.compl.cont_status & CONT_LOCAL == 0
                {
                    return false;
                }
                complete(self)
            }
            // `ins_ctrl_ey`: in the scroll mode Ctrl+Y and Ctrl+E scroll the window.
            Some(k @ ('\x05' | '\x19')) if m == Cx::Scroll => {
                consume(self);
                if k == '\x19' {
                    self.scrolldown_clamp();
                } else {
                    self.scrollup_clamp();
                }
                true
            }
            _ if self.ins_compl_pum_key(key) => complete(self),
            _ => false,
        }
    }
}

/// What `ins_compl_add_tv` made of one item of a List of `complete()`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Added {
    Fail = 0,
    Ok = 1,
    NotDone = 2,
}

impl Editor {
    /// `ins_compl_long_shown_match`: the shown match is longer than what is typed.
    fn ins_compl_long_shown_match(&self) -> bool {
        !self.compl.list.is_empty()
            && self.compl.list[self.compl.shown].str.len()
                > self.compl_cur_byte().saturating_sub(self.compl.col)
    }

    /// Insert mode, also while the expression of `Ctrl+R =` is evaluated (`State & MODE_INSERT`).
    pub(super) fn in_insert_state(&self) -> bool {
        self.mode == Mode::Insert
            || matches!(
                self.expr_from,
                Some(super::cmdline::ExprFrom::Insert { .. })
            )
    }

    /// `ins_compl_init_get_longest`: the next matches do not look for the longest text, unless a key of Insert mode says so.
    pub(super) fn ins_compl_init_get_longest(&mut self) {
        if self.mode == Mode::Insert {
            self.compl.get_longest = false;
        }
    }

    /// `complete_check()`: `ins_compl_check_keys(0, true)`, and whether the search is to stop.
    pub(super) fn ins_compl_check_keys_func(&mut self) -> bool {
        self.ins_compl_check_keys(0, true);
        self.ins_compl_interrupted()
    }

    /// `ins_compl_active`.
    pub(super) fn ins_compl_active(&self) -> bool {
        self.compl.started
    }

    /// `ins_compl_add_tv`: a match from an item of the List of `complete()` or `complete_add()`: a word, or a Dictionary with
    /// `word`, `abbr`, `menu`, `kind`, `info`, `user_data`, `icase`, `dup`, `empty` and `equal`.
    pub(super) fn ins_compl_add_tv(&mut self, tv: &Value, dir: Option<bool>) -> Added {
        let fwd = dir.unwrap_or(self.compl.fwd);
        let mut m = Match {
            number: -1,
            ..Match::default()
        };
        let (mut dup, mut empty) = (false, false);
        let word = if let Value::Dict(d) = tv {
            let get = |k: &str| d.borrow().map.get(k).map(|i| i.tv.clone());
            let text = |e: &mut Self, k: &str| get(k).map(|v| e.tv_str(&v));
            let word = text(self, "word");
            // `tv_dict_get_string(.., save)`: an empty string is no text.
            let some = |o: Option<String>| o.filter(|s| !s.is_empty());
            m.abbr = some(text(self, "abbr"));
            m.menu = some(text(self, "menu"));
            m.kind = some(text(self, "kind"));
            m.info = some(text(self, "info"));
            // `get_user_highlight_id`: the group is made when it is not there; `syn_id2name` gives its name back as it was made.
            let group = |e: &mut Self, k: &str| {
                let id = some(text(e, k)).map_or(0, |n| e.hl_groups.check_group(&n));
                e.hl_groups.group_name(id as i64).map(str::to_string)
            };
            m.abbr_hl = group(self, "abbr_hlgroup");
            m.kind_hl = group(self, "kind_hlgroup");
            m.user_data = get("user_data");
            if get("icase").is_some_and(|v| self.nr(&v) != 0) {
                m.flags |= CP_ICASE;
            }
            dup = get("dup").is_some_and(|v| self.nr(&v) != 0);
            empty = get("empty").is_some_and(|v| self.nr(&v) != 0);
            if get("equal").is_some_and(|v| self.nr(&v) != 0) {
                m.flags |= CP_EQUAL;
            }
            word
        } else {
            self.str_chk(tv)
        };
        let Some(word) = word else { return Added::Fail };
        if !empty && word.is_empty() {
            return Added::Fail;
        }
        m.str = word;
        if self.ins_compl_add_match(m, fwd, dup) {
            Added::Ok
        } else {
            Added::NotDone
        }
    }

    /// `ins_compl_add_list`: the items of the List, the first one in the direction of the completion and the rest after it.
    fn ins_compl_add_list(&mut self, items: &[Value]) {
        let mut dir = self.compl.fwd;
        for it in items {
            if self.ins_compl_add_tv(it, Some(dir)) == Added::Ok {
                // If dir was BACKWARD then honor it just once.
                dir = true;
            } else if self.scripts.did_emsg {
                break;
            }
        }
    }

    /// `set_completion`: `complete()` starts a completion of the text from byte `startcol` to the cursor with `items`.
    pub(super) fn set_completion(&mut self, startcol: usize, items: &[Value]) {
        let cot = self.cot();
        let (longest, no_insert, no_select) = (
            cot & COT_LONGEST != 0,
            cot & COT_NOINSERT != 0,
            cot & COT_NOSELECT != 0,
        );
        // If already doing completions stop it.
        if self.compl.started || self.compl.mode != Cx::Normal {
            self.ins_compl_prep(KeyEvent::from(KeyCode::Char('\0')));
        }
        self.ins_compl_clear();
        self.ins_compl_free();
        self.compl.get_longest = longest;
        self.compl.fwd = true;
        let cur = self.compl_cur_byte();
        let startcol = startcol.min(cur);
        self.compl.col = startcol;
        self.compl.startpos = (self.win.line, startcol);
        self.compl.lnum = self.win.line;
        self.compl.length = cur - startcol;
        // compl_pattern doesn't need to be set
        let line = self.compl_cur_line();
        self.compl.orig = line.get(startcol..cur).unwrap_or("").to_string();
        let flags = CP_ORIGINAL_TEXT
            | if self.buf.opts.ignorecase {
                CP_ICASE
            } else {
                0
            };
        let orig = self.compl.orig.clone();
        if !self.ins_compl_add(&orig, flags, true, None) {
            return;
        }
        self.compl.mode = Cx::Eval;
        self.ins_compl_add_list(items);
        self.compl.matches = self.ins_compl_make_cyclic();
        self.compl.started = true;
        self.compl.used_match = true;
        self.compl.curr = 0;
        self.validate_cursor();
        let saved_view = (self.win.wrow, self.win.left);
        let select = !(no_select || longest);
        if no_insert || !select {
            // `K_DOWN`, `K_UP`: the match is selected, not inserted.
            self.ins_complete_dir(true, false, 1, false);
            if !select {
                self.ins_complete_dir(false, false, 1, false);
            }
        } else {
            self.ins_complete_dir(true, true, 1, false);
        }
        self.compl.enter_selects = no_insert;
        // Lazily show the popup menu.
        self.show_pum(saved_view);
        self.may_trigger_modechanged();
    }

    /// `ins_compl_mode`: the name of the kind of completion that is going on.
    fn ins_compl_mode(&self) -> &'static str {
        let m = self.compl.mode;
        if m == Cx::NotDefinedYet || m == Cx::Scroll || self.compl.started {
            m.name()
        } else {
            ""
        }
    }

    /// `fill_complete_info_dict`.
    fn fill_complete_info_dict(&self, i: usize, add_match: bool) -> Value {
        let mut d = super::script::value::DictMap::new();
        let mut items = self.ins_compl_dict(i);
        if add_match {
            items.insert(5, ("match", Value::Bool(self.compl.list[i].in_array)));
        }
        for (k, v) in items {
            d.insert(k.into(), v);
        }
        Value::dict(d)
    }

    /// `get_complete_info`: the answer of `complete_info()` for the items of `what` (all but `matches` and `completed` without it).
    pub(super) fn get_complete_info(&mut self, what: Option<Vec<String>>) -> Value {
        const MODE: u8 = 1;
        const PUM_VISIBLE: u8 = 2;
        const ITEMS: u8 = 4;
        const SELECTED: u8 = 8;
        const COMPLETED: u8 = 16;
        const MATCHES: u8 = 32;
        const PREINSERTED: u8 = 64;
        let flag = match &what {
            None => !(MATCHES | COMPLETED),
            Some(w) => w.iter().fold(0, |f, k| {
                f | match k.as_str() {
                    "mode" => MODE,
                    "pum_visible" => PUM_VISIBLE,
                    "items" => ITEMS,
                    "selected" => SELECTED,
                    "completed" => COMPLETED,
                    "matches" => MATCHES,
                    "preinserted_text" => PREINSERTED,
                    _ => 0,
                }
            }),
        };
        let mut d = super::script::value::DictMap::new();
        if flag & MODE != 0 {
            d.insert("mode".into(), Value::Str(self.ins_compl_mode().into()));
        }
        if flag & PUM_VISIBLE != 0 {
            d.insert(
                "pum_visible".into(),
                Value::Int(i64::from(self.pum_visible())),
            );
        }
        if flag & PREINSERTED != 0 {
            let line = self.compl_cur_line();
            let (cur, end) = (self.compl_cur_byte(), self.compl.ins_end_col);
            d.insert(
                "preinserted_text".into(),
                Value::Str(
                    if end > cur {
                        line.get(cur..end).unwrap_or("")
                    } else {
                        ""
                    }
                    .into(),
                ),
            );
        }
        if flag & (ITEMS | SELECTED | MATCHES | COMPLETED) != 0 {
            let (has_items, has_matches, has_completed) = (
                flag & ITEMS != 0,
                flag & MATCHES != 0,
                flag & COMPLETED != 0,
            );
            if flag & SELECTED != 0
                && !self.compl.list.is_empty()
                && self.compl.list[self.compl.curr].number == -1
            {
                self.ins_compl_update_sequence_numbers();
            }
            let mut list = Vec::new();
            let mut selected_idx = -1;
            let mut list_idx = 0;
            for i in 0..self.compl.list.len() {
                if self.compl.orig_at(i) {
                    continue;
                }
                if has_items || (has_matches && self.compl.list[i].in_array) {
                    list.push(self.fill_complete_info_dict(i, has_matches && has_items));
                }
                if self.compl.list[self.compl.curr].number == self.compl.list[i].number {
                    selected_idx = list_idx;
                }
                if !has_matches || self.compl.list[i].in_array {
                    list_idx += 1;
                }
            }
            if has_items || has_matches {
                d.insert(
                    (if has_matches && !has_items {
                        "matches"
                    } else {
                        "items"
                    })
                    .into(),
                    Value::list(list),
                );
            }
            if flag & SELECTED != 0 {
                d.insert("selected".into(), Value::Int(selected_idx));
                if let Some(wp) = self.win_float_find_preview() {
                    d.insert("preview_winid".into(), Value::Int(wp as i64));
                    d.insert(
                        "preview_bufnr".into(),
                        Value::Int(self.window_by_id(wp).map_or(0, |w| w.buf) as i64),
                    );
                }
            }
            if selected_idx != -1 && has_completed {
                d.insert(
                    "completed".into(),
                    self.fill_complete_info_dict(self.compl.curr, false),
                );
            }
        }
        Value::dict(d)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const KW: fn() -> Chartab = Chartab::default;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn a_pattern_matches_at_the_start_of_a_word() {
        let kw = KW();
        let p = Pat::Prefix("fo".into());
        // `\<fo`: not in the middle of a word, and the class of the char before decides: `日本` and `ひら` are two words.
        assert_eq!(p.first_match_from("xfo fob", 0, false, &kw), Some((4, 6)));
        assert_eq!(p.first_match_from("foo", 1, false, &kw), None);
        assert_eq!(
            Pat::Prefix("ひ".into()).first_match_from("日本ひら", 0, false, &kw),
            Some((6, 9))
        );
        assert_eq!(
            Pat::Prefix("FO".into()).first_match_from("fo", 0, true, &kw),
            Some((0, 2))
        );
        assert_eq!(
            Pat::Prefix("FO".into()).first_match_from("fo", 0, false, &kw),
            None
        );
        // `\<\k\k`: two keyword chars; `\<{c}\k`: the char and one more.
        assert_eq!(
            Pat::TwoKw.first_match_from("a bc", 0, false, &kw),
            Some((2, 4))
        );
        assert_eq!(
            Pat::OneChar('f').first_match_from("f fo", 0, false, &kw),
            Some((2, 4))
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn a_word_ends_where_its_class_changes() {
        let kw = KW();
        assert_eq!(find_word_end("foo-bar", 0, &kw), 3);
        assert_eq!(find_word_end("日本ひら x", 0, &kw), 6);
        assert_eq!(find_word_end("foo", 3, &kw), 3);
        let dash = Chartab::parse("@,48-57,_,192-255,-").expect("valid");
        assert_eq!(find_word_end("foo-bar baz", 0, &dash), 7);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn case_and_flags() {
        assert!(strnicmp("Foobar", "fOO") && !strnicmp("Fo", "foo"));
        assert_eq!(
            cot_flags("menu,longest,noselect,popup"),
            COT_MENU | COT_LONGEST | COT_NOSELECT | COT_POPUP
        );
        assert!(is_lower('\u{df}') && is_upper('A') && !is_upper('1') && !is_lower('A'));
    }
}
