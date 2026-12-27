//! Command-line completion: the candidates for the word before the cursor (`wild`'s sources), the
//! steps of `wildmode`, the menu (`wildmenu`, `wildoptions`), `wildignore` and `wildchar`.

use std::fs;

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};
use nucleo_matcher::{
    Config, Matcher,
    pattern::{AtomKind, CaseMatching, Normalization, Pattern},
};

use super::{Editor, Mode, ex, filetype, highlight::Highlights, options};

// ---- options ----------------------------------------------------------------------------------

/// What one press of `wildchar` does (an entry of `wildmode`).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) struct Step {
    pub full: bool,
    pub longest: bool,
    pub list: bool,
    /// Buffer names come most recently used first.
    pub lastused: bool,
    /// With 'wildmenu', the first press shows the menu and puts nothing on the line: no match chosen (`noselect`), or the first one
    /// chosen in the menu only (`noinsert`; `Ctrl+Y` puts it on the line).
    pub noselect: bool,
    pub noinsert: bool,
}

/// `wildmode`: up to four entries of `:`-joined `full`, `longest`, `list`, `lastused`, `noselect`, `noinsert` (an empty
/// entry completes the first match).
pub(super) fn parse_mode(s: &str) -> Option<Vec<Step>> {
    let steps: Vec<&str> = s.split(',').collect();
    if steps.len() > 4 {
        return None;
    }
    steps
        .into_iter()
        .map(|st| {
            let mut step = Step::default();
            if !st.is_empty() {
                for w in st.split(':') {
                    match w {
                        "full" => step.full = true,
                        "longest" => step.longest = true,
                        "list" => step.list = true,
                        "lastused" => (step.full, step.lastused) = (true, true),
                        "noselect" => step.noselect = true,
                        "noinsert" => step.noinsert = true,
                        _ => return None,
                    }
                }
            }
            Some(step)
        })
        .collect()
}

pub(super) fn valid_mode(s: &str) -> bool {
    parse_mode(s).is_some()
}

/// A key as written for `wildchar`: `<Tab>`, `<S-Tab>`, `<C-x>`, `<Esc>`, `<CR>`, `<Space>`, or its code.
pub(super) fn parse_key(s: &str) -> Option<(KeyCode, bool)> {
    let ctrl_letter = |c: char| {
        c.is_ascii_alphabetic()
            .then(|| (KeyCode::Char(c.to_ascii_lowercase()), true))
    };
    if let Some(inner) = s.strip_prefix('<').and_then(|r| r.strip_suffix('>')) {
        return match inner.to_ascii_lowercase().as_str() {
            "tab" => Some((KeyCode::Tab, false)),
            "s-tab" => Some((KeyCode::BackTab, false)),
            "esc" => Some((KeyCode::Escape, false)),
            "cr" | "enter" => Some((KeyCode::Enter, false)),
            "space" => Some((KeyCode::Char(' '), false)),
            c => {
                let mut it = c.strip_prefix("c-")?.chars();
                ctrl_letter(it.next().filter(|_| it.next().is_none())?)
            }
        };
    }
    let n: u32 = s.parse().ok()?;
    match n {
        9 => Some((KeyCode::Tab, false)),
        27 => Some((KeyCode::Escape, false)),
        13 => Some((KeyCode::Enter, false)),
        1..=26 => ctrl_letter(char::from(b'a' + n as u8 - 1)),
        n => char::from_u32(n)
            .filter(|c| !c.is_control())
            .map(|c| (KeyCode::Char(c), false)),
    }
}

/// `key_is` for the number 'wildchar' and 'wildcharm' hold: a char as `key_is` reads it, or a key with a code of its own
/// (`<F1>`, `<Up>`, `<S-Tab>`, `<S-F1>`) with its modifiers.
pub(super) fn key_is_num(n: i64, key: KeyEvent) -> bool {
    if n >= 0 {
        return key_is(&n.to_string(), key);
    }
    // `K_S_TAB` is what a terminal reports as BackTab.
    if n == -17003 {
        return key.code == KeyCode::BackTab;
    }
    super::script::key_event(n).is_some_and(|(code, mods)| {
        key.code == code && key.modifiers & (KeyModifiers::SHIFT | KeyModifiers::CONTROL) == mods
    })
}

pub(super) fn key_is(spec: &str, key: KeyEvent) -> bool {
    let Some((code, ctrl)) = parse_key(spec) else {
        return false;
    };
    key.code == code
        && (code == KeyCode::BackTab || key.modifiers.contains(KeyModifiers::CONTROL) == ctrl)
}

// ---- globs and matching -----------------------------------------------------------------------

/// `*`, `?` and `[abc]` / `[a-z]` / `[!a]` against all of `text`; `*` and `?` stay inside a path
/// component, `**` crosses `/`.
fn glob(pat: &[char], text: &[char]) -> bool {
    match pat.first() {
        None => text.is_empty(),
        Some('*') if pat.get(1) == Some(&'*') => {
            let rest = pat
                .iter()
                .position(|&c| c != '*')
                .map_or(&pat[pat.len()..], |i| &pat[i..]);
            (0..=text.len()).any(|i| glob(rest, &text[i..]))
        }
        Some('*') => (0..=text.len())
            .take_while(|&i| i == 0 || text[i - 1] != '/')
            .any(|i| glob(&pat[1..], &text[i..])),
        Some('?') => text.first().is_some_and(|&c| c != '/') && glob(&pat[1..], &text[1..]),
        Some('[') => {
            let Some(end) = pat[1..].iter().position(|&c| c == ']').map(|i| i + 1) else {
                return text.first() == Some(&'[') && glob(&pat[1..], &text[1..]);
            };
            let Some(&c) = text.first() else { return false };
            let (neg, set) = match pat[1..end].split_first() {
                Some(('!' | '^', rest)) => (true, rest),
                _ => (false, &pat[1..end]),
            };
            let mut hit = false;
            let mut i = 0;
            while i < set.len() {
                if set.get(i + 1) == Some(&'-') && i + 2 < set.len() {
                    hit |= (set[i]..=set[i + 2]).contains(&c);
                    i += 3;
                } else {
                    hit |= set[i] == c;
                    i += 1;
                }
            }
            hit != neg && glob(&pat[end + 1..], &text[1..])
        }
        Some(&p) => text.first() == Some(&p) && glob(&pat[1..], &text[1..]),
    }
}

/// Whether `wildignore` (comma separated globs) rules out `dir` + `name`: a glob with a `/` is
/// matched against the whole path, the others against the name.
pub(super) fn ignored(wildignore: &str, dir: &str, name: &str, ic: bool) -> bool {
    let low = |s: &str| -> Vec<char> {
        if ic { s.to_lowercase() } else { s.to_string() }
            .chars()
            .collect()
    };
    let (full, name) = (low(&format!("{dir}{name}")), low(name));
    wildignore.split(',').filter(|g| !g.is_empty()).any(|g| {
        let g = low(g);
        glob(&g, if g.contains(&'/') { &full } else { &name })
    })
}

/// `items` that match `token`: those it is a prefix of, or (`fuzzy`) fuzzy matches, best first;
/// `anywhere` (buffer names) takes the ones that contain it.
fn filter(
    items: impl IntoIterator<Item = String>,
    token: &str,
    fuzzy: bool,
    anywhere: bool,
    ic: bool,
) -> Vec<String> {
    if fuzzy && !token.is_empty() {
        let mut matcher = Matcher::new(Config::DEFAULT);
        let pattern = Pattern::new(
            token,
            CaseMatching::Ignore,
            Normalization::Smart,
            AtomKind::Fuzzy,
        );
        let mut hits = pattern.match_list(items, &mut matcher);
        hits.sort_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
        return hits.into_iter().map(|h| h.0).collect();
    }
    let low = |s: &str| {
        if ic || anywhere {
            s.to_lowercase()
        } else {
            s.to_string()
        }
    };
    let token = low(token);
    items
        .into_iter()
        .filter(|i| {
            if anywhere {
                low(i).contains(&token)
            } else {
                low(i).starts_with(&token)
            }
        })
        .collect()
}

/// The longest text all `items` start with; `fold`: case is ignored ('fileignorecase' for names of files, directories,
/// shell commands and buffers), the text is the first item's.
fn common_prefix(items: &[String], fold: bool) -> String {
    let Some((first, rest)) = items.split_first() else {
        return String::new();
    };
    let mut end = first.len();
    for it in rest {
        end = end.min(
            first
                .char_indices()
                .zip(it.chars())
                .take_while(|&((_, a), b)| {
                    a == b || (fold && a.to_lowercase().eq(b.to_lowercase()))
                })
                .last()
                .map_or(0, |((i, c), _)| i + c.len_utf8()),
        );
    }
    first[..end].to_string()
}

// ---- candidates -------------------------------------------------------------------------------

/// Where the word being completed starts in the line, and what it can become.
pub(super) struct Cand {
    pub start: usize,
    pub items: Vec<String>,
}

fn expand_dir(dir: &str) -> String {
    let mut d = dir.to_string();
    if let Some(rest) = d.strip_prefix('~')
        && (rest.is_empty() || rest.starts_with('/'))
        && let Some(home) = std::env::var_os("HOME")
    {
        d = format!("{}{rest}", home.to_string_lossy());
    }
    // `$VAR` up to the next `/`.
    while let Some(i) = d.find('$') {
        let end = d[i + 1..]
            .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
            .map_or(d.len(), |e| i + 1 + e);
        let value = std::env::var(&d[i + 1..end]).unwrap_or_default();
        d.replace_range(i..end, &value);
    }
    d
}

/// `fuzzymatches_to_strmatches`: the fuzzy matches of `token`, best first.
pub(super) fn fuzzy_filter(items: Vec<String>, token: &str) -> Vec<String> {
    filter(items, token, true, false, false)
}

/// The characters a file name has a backslash before on the command line (`PATH_ESC_CHARS`), and those of an argument of a shell command.
const PATH_ESC: &str = " \t\n*?[{`$\\%#'\"|!<";
const SHELL_ESC: &str = "();&>";

/// `vim_strsave_fnameescape`: `name` as a word of the command line; a leading `+` would be the start of `+cmd`.
fn escape_fname(name: &str, shell: bool) -> String {
    let mut out = String::with_capacity(name.len());
    for (i, c) in name.chars().enumerate() {
        if PATH_ESC.contains(c) || (shell && SHELL_ESC.contains(c)) || (i == 0 && c == '+') {
            out.push('\\');
        }
        out.push(c);
    }
    out
}

/// `backslash_halve`: the name a word of file names stands for (`a\ b` is `a b`, `\$` is `$`).
fn unescape_fname(word: &str) -> String {
    let mut out = String::with_capacity(word.len());
    let mut it = word.chars().peekable();
    while let Some(c) = it.next() {
        match it.peek() {
            Some(&n)
                if c == '\\' && (PATH_ESC.contains(n) || SHELL_ESC.contains(n) || n == '+') =>
            {
                out.push(n);
                it.next();
            }
            _ => out.push(c),
        }
    }
    out
}

impl Editor {
    /// `expand_shellcmd`: a word with no `/` is a command of `$PATH` (or a directory here), else a path.
    fn shellcmd_candidates(&self, token: &str, start: usize) -> Cand {
        if token.contains('/') || token.starts_with('~') {
            return self.file_candidates(token, start);
        }
        let mut names: Vec<String> = std::env::var_os("PATH")
            .map(|p| std::env::split_paths(&p).collect::<Vec<_>>())
            .unwrap_or_default()
            .into_iter()
            .flat_map(|d| fs::read_dir(d).into_iter().flatten().filter_map(Result::ok))
            .filter(|e| {
                e.metadata().is_ok_and(|m| {
                    m.is_file()
                        && std::os::unix::fs::PermissionsExt::mode(&m.permissions()) & 0o111 != 0
                })
            })
            .filter_map(|e| e.file_name().into_string().ok())
            .collect();
        names.extend(
            self.file_candidates(token, start)
                .items
                .into_iter()
                .filter(|i| i.ends_with('/')),
        );
        names.sort();
        names.dedup();
        Cand {
            start,
            items: filter(names, token, self.fuzzy(), false, false),
        }
    }

    /// How a name chosen for the word at the end of `line` goes on the command line: see `Wild::escape`.
    fn escape_of(&self, line: &str) -> Option<bool> {
        if let Some(i) = &self.input_line {
            return matches!(
                i.complete,
                Some(("file" | "dir" | "file_in_path" | "dir_in_path", _))
            )
            .then_some(false);
        }
        let (ctx, base) = self.set_cmd_context_at(line);
        if !matches!(ctx.kind, "file" | "dir" | "file_in_path" | "dir_in_path") {
            return None;
        }
        let shell = line[base..ctx.start.min(line.len())]
            .split([' ', '\t'])
            .any(|w| {
                w.starts_with('!') || super::script::cmdline::find_command(w) == Some("terminal")
            });
        Some(shell)
    }

    fn fuzzy(&self) -> bool {
        self.buf.opts.wildoptions.split(',').any(|o| o == "fuzzy")
    }

    /// `cmdline_fuzzy_complete`: 'wildoptions' has `fuzzy`.
    pub(super) fn wild_fuzzy(&self) -> bool {
        self.fuzzy()
    }

    fn file_candidates(&self, token: &str, word: usize) -> Cand {
        let o = &self.buf.opts;
        let (dir, prefix) = match token.rfind('/') {
            Some(i) => (&token[..=i], &token[i + 1..]),
            None => ("", token),
        };
        let real = expand_dir(dir);
        let mut names: Vec<String> = fs::read_dir(if real.is_empty() { "." } else { &real })
            .into_iter()
            .flatten()
            .filter_map(Result::ok)
            .filter_map(|e| {
                let n = e.file_name().into_string().ok()?;
                // Hidden files only when asked for.
                if n.starts_with('.') && !prefix.starts_with('.')
                    || ignored(&o.wildignore, dir, &n, o.wildignorecase)
                {
                    return None;
                }
                Some(format!("{n}{}", if e.path().is_dir() { "/" } else { "" }))
            })
            .collect();
        // `gen_expand_wildcards`: `pstrcmp` order; `EW_ICASE` or 'fileignorecase' match the name ignoring case.
        names.sort_by(|a, b| super::script::expand::pathcmp(a, b));
        let ic = o.wildignorecase || super::script::expand::fic();
        let items = filter(names, prefix, self.fuzzy(), false, ic)
            .into_iter()
            .map(|n| format!("{dir}{n}"))
            .collect();
        Cand { start: word, items }
    }

    /// Whether `:set {option}={value}` is taken by rim (tried on a copy of the options); a value that ends in `:` or `=` is the start of one (`wait:`).
    fn set_takes(&self, option: &str, value: &str) -> bool {
        let mut opts = self.buf.opts.clone();
        // `.` and `$` of 'diffanchors' are the lines of the current window.
        opts.addr_lines = (self.win.line as i64 + 1, self.line_count() as i64);
        let try_set = |opts: &mut options::Options, v: &str| {
            opts.set_all_from(
                &format!("{option}={v}"),
                Some(&self.global_opts),
                options::SetCtx::default(),
            )
            .1
            .is_none()
        };
        try_set(&mut opts, value)
            || (value.ends_with([':', '=']) && try_set(&mut opts, &format!("{value}1")))
    }

    fn set_candidates(&self, token: &str, word: usize) -> Cand {
        let fuzzy = self.fuzzy();
        if let Some(at) = token.find(['=', ':']) {
            let (name, value) = (
                token[..at].trim_end_matches(['+', '-', '^']),
                &token[at + 1..],
            );
            let after = word + at + 1;
            let lists = super::setvalues::SET_LISTS
                .iter()
                .find(|(n, sh, ..)| *n == name || (!sh.is_empty() && *sh == name));
            let (mut items, start) = match (name, lists) {
                ("filetype" | "ft", _) => {
                    let part_at = value.rfind([',', '.']).map_or(0, |i| i + 1);
                    (
                        filter(
                            filetype::ALL.iter().map(|s| s.to_string()),
                            &value[part_at..],
                            fuzzy,
                            false,
                            false,
                        ),
                        after + part_at,
                    )
                }
                // A list of flags: what is typed is not offered again, and the flag goes at the end.
                (_, Some((_, _, true, all))) => (
                    all.iter()
                        .filter(|f| !value.contains(**f))
                        .map(|f| f.to_string())
                        .collect(),
                    after + value.len(),
                ),
                // Words: the one at the end is a prefix (after a `,` or a `:`).
                (_, Some((_, _, false, all))) => {
                    let part_at = value.rfind([',', ':']).map_or(0, |i| i + 1);
                    (
                        filter(
                            all.iter().map(|s| s.to_string()),
                            &value[part_at..],
                            fuzzy,
                            false,
                            false,
                        ),
                        after + part_at,
                    )
                }
                _ => (Vec::new(), after),
            };
            // Neovim's lists, cut to what rim has: the option, and the values `:set` takes.
            if lists.is_some() && name != "filetype" && name != "ft" {
                match options::long(name) {
                    Some(long) => items.retain(|i| self.set_takes(long, i)),
                    None => items.clear(),
                }
            }
            // With nothing typed the first match is the value the option has now (`ExpandOldSetting`), a blank and a backslash escaped.
            if value.is_empty()
                && let Some(old) = options::long(name).and_then(|n| self.buf.opts.show(n).split_once('=').map(|(_, v)| v.to_string()))
                // (An option with a list of values has no old value to show when it is empty.)
                && (!old.is_empty() || lists.is_none())
            {
                items.retain(|i| *i != old);
                items.insert(0, old.replace('\\', "\\\\").replace(' ', "\\ "));
            }
            return Cand { start, items };
        }
        // (`is_option_hidden`: never a candidate.)
        let mut names: Vec<String> = options::NAMES
            .iter()
            .filter(|n| options::hidden(n.0).is_none())
            .map(|n| n.0.to_string())
            .chain(["fileformat"].map(String::from))
            .collect();
        let flags: Vec<&str> = options::NAMES
            .iter()
            .filter(|n| n.2 && options::hidden(n.0).is_none())
            .map(|n| n.0)
            .collect();
        for (pre, on) in [
            ("no", token.starts_with("no")),
            ("inv", token.starts_with("inv")),
        ] {
            if on {
                names.extend(flags.iter().map(|f| format!("{pre}{f}")));
            }
        }
        names.sort();
        Cand {
            start: word,
            items: filter(names, token, fuzzy, false, false),
        }
    }

    fn highlight_candidates(&self, token: &str, word: usize, done: &[&str]) -> Cand {
        let fuzzy = self.fuzzy();
        let groups = self.hl_groups.group_names();
        let strs = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        let first = done.first().copied().unwrap_or("");
        let (pool, start) = match (done.len(), first) {
            (0, _) => (
                groups
                    .into_iter()
                    .chain(strs(&["clear", "default", "link"]))
                    .collect::<Vec<_>>(),
                word,
            ),
            (1, "default") => (groups.into_iter().chain(strs(&["link"])).collect(), word),
            (_, "clear") if done.len() == 1 => (groups, word),
            (1 | 2, "link") => (groups, word),
            (2 | 3, "default") if done.get(1) == Some(&"link") => (groups, word),
            _ => match token.split_once('=') {
                None => (
                    strs(&[
                        "ctermfg=", "ctermbg=", "cterm=", "guifg=", "guibg=", "guisp=", "gui=",
                    ]),
                    word,
                ),
                Some((key, value)) => {
                    let values: Vec<String> = match key {
                        "ctermfg" | "ctermbg" | "guifg" | "guibg" | "guisp" => {
                            Highlights::color_names()
                                .map(String::from)
                                .chain(["NONE".into()])
                                .collect()
                        }
                        "cterm" | "gui" => Highlights::attr_names()
                            .map(String::from)
                            .chain(["NONE".into()])
                            .collect(),
                        _ => Vec::new(),
                    };
                    let at = if matches!(key, "cterm" | "gui") {
                        value.rfind(',').map_or(0, |i| i + 1)
                    } else {
                        0
                    };
                    let start = word + key.len() + 1 + at;
                    return Cand {
                        start,
                        items: filter(values, &value[at..], fuzzy, false, true),
                    };
                }
            },
        };
        Cand {
            start,
            items: filter(pool, token, fuzzy, false, false),
        }
    }

    fn buffer_candidates(&self, token: &str, word: usize, diff: bool) -> Cand {
        // `BUF_DIFF_FILTER`: the buffers `:diffget` and `:diffput` can take, in diff mode and not the current one.
        let mut all: Vec<_> = self
            .all_buffers()
            .into_iter()
            .filter(|b| b.listed && (!diff || (b.id != self.buf.id && self.diff_mode_buf(b.id))))
            .collect();
        if parse_mode(&self.buf.opts.wildmode).is_some_and(|s| s.iter().any(|st| st.lastused)) {
            // The buffer being edited is the latest one used.
            all.sort_by_key(|b| {
                std::cmp::Reverse(if b.id == self.buf.id {
                    u64::MAX
                } else {
                    b.used
                })
            });
        }
        // A buffer with no name has nothing to match a word with.
        let all = all
            .into_iter()
            .filter(|b| token.is_empty() || b.path_name().is_some() || b.title.is_some());
        if self.fuzzy() {
            let names = all.map(|b| b.name()).collect::<Vec<_>>();
            return Cand {
                start: word,
                items: filter(names, token, true, true, true),
            };
        }
        // `ExpandBufnames`: the `addstar` pattern without its `^`, a magic regexp matched anywhere in the short name or the
        // full one (`buflist_match` with 'fileignorecase' or 'wildignorecase').
        let pat = super::script::cmdexpand::addstar(token, false, true);
        let ic = super::script::expand::fic() || self.buf.opts.wildignorecase;
        let Some(re) = super::bufarg::vim_regex_magic(&pat[1..], ic, true) else {
            return Cand {
                start: word,
                items: Vec::new(),
            };
        };
        let items = all
            .filter(|b| {
                let full = b
                    .path
                    .as_ref()
                    .map(|p| std::path::absolute(p).unwrap_or_else(|_| p.clone()));
                re.is_match(&b.name())
                    || full.is_some_and(|f| re.is_match(&f.display().to_string()))
            })
            .map(|b| b.name())
            .collect();
        Cand { start: word, items }
    }

    /// What the word before the cursor (the end of `line`) can become, or none when no command takes anything there: the list the
    /// kind of `set_cmd_context` names (`ExpandFromContext`); what has no name of its own there (values of options, attributes of
    /// `:highlight`, the menus) is the chain of `candidates_legacy`.
    pub(in crate::editor) fn candidates(&self, line: &str) -> Option<Cand> {
        let (ctx, base) = self.set_cmd_context_at(line);
        let start = ctx.start.min(line.len());
        let token = &line[start..];
        let fuzzy = self.fuzzy();
        let by_kind = match ctx.kind {
            "" | "menu" => None,
            "command" => {
                let names = ex::NAMES
                    .iter()
                    .map(|n| n.to_string())
                    .chain(self.ucmd_names())
                    .collect::<Vec<_>>();
                Some(Cand {
                    start,
                    items: filter(names, token, fuzzy, false, false),
                })
            }
            "shellcmd" => Some(self.shellcmd_candidates(token, start)),
            "file" | "file_in_path" => Some(self.file_candidates(&unescape_fname(token), start)),
            "dir" | "dir_in_path" => {
                let mut c = self.file_candidates(&unescape_fname(token), start);
                c.items.retain(|i| i.ends_with('/'));
                Some(c)
            }
            "buffer" | "diff_buffer" => {
                Some(self.buffer_candidates(token, start, ctx.kind == "diff_buffer"))
            }
            // The groups complete with the events of `:autocmd` and `:doautocmd`.
            "event"
                if line[..start].split([' ', '\t', '|']).any(|w| {
                    matches!(
                        super::script::cmdline::find_command(w.trim_end_matches('!')),
                        Some("autocmd" | "doautocmd" | "doautoall")
                    )
                }) =>
            {
                let mut items = self.expand_generic("augroup", token).unwrap_or_default();
                items.extend(self.expand_generic("event", token).unwrap_or_default());
                Some(Cand { start, items })
            }
            "option" => Some(self.set_candidates(token, start)),
            // `:highlight` itself has words of its own (`clear`, `default`, `link`) and its attributes: the first chain.
            "highlight"
                if line[base..start].split([' ', '\t']).any(|w| {
                    super::script::cmdline::find_command(w.trim_end_matches('!'))
                        == Some("highlight")
                }) =>
            {
                None
            }
            "highlight" => Some(Cand {
                start,
                items: filter(self.hl_groups.group_names(), token, fuzzy, false, false),
            }),
            "color" => Some(Cand {
                start,
                items: filter(self.color_scheme_names(), token, fuzzy, false, false),
            }),
            // `custom,Func` calls a function: `ucmd_custom_candidates` does it, the line of a user command is `candidates_legacy`.
            k if k.starts_with("custom,") || k.starts_with("customlist,") => None,
            k => self
                .expand_generic(k, token)
                .map(|items| Cand { start, items })
                .or_else(|| self.ucmd_kind_candidates(k, line, token, start)),
        };
        // A kind with nothing for the word may still be one the first chain knew (the file types rim has built in).
        // The values of an option: the words of `:set`, `:setlocal` and `:setglobal` (the first chain knows `:set` only).
        let cmd = line[base..].trim_start_matches(|c: char| !c.is_ascii_alphabetic());
        let cmd = &cmd[..cmd
            .find(|c: char| !c.is_ascii_alphabetic())
            .unwrap_or(cmd.len())];
        if by_kind.is_none()
            && ctx.kind.is_empty()
            && matches!(
                super::script::cmdline::find_command(cmd),
                Some("set" | "setlocal" | "setglobal")
            )
            && line.len() > base + cmd.len()
        {
            let mut w = 0;
            let b = line.as_bytes();
            let mut i = base;
            while i < b.len() {
                match b[i] {
                    b'\\' if i + 1 < b.len() => i += 2,
                    b' ' | b'\t' => {
                        i += 1;
                        w = i;
                    }
                    _ => i += 1,
                }
            }
            return Some(self.set_candidates(&line[w..], w));
        }
        match by_kind {
            Some(c) if !c.items.is_empty() || ctx.kind != "filetype" => Some(c),
            // The first chain knows the command, not the modifiers and the `|` before it.
            _ => self.candidates_legacy(&line[base..]).map(|c| Cand {
                start: base + c.start,
                items: c.items,
            }),
        }
    }

    /// The chain of command names the first version of the completion used.
    pub(in crate::editor) fn candidates_legacy(&self, line: &str) -> Option<Cand> {
        let start = line.find(|c: char| c.is_ascii_alphabetic())?;
        let rest = &line[start..];
        let Some(ws) = rest.find(char::is_whitespace) else {
            let names = ex::NAMES
                .iter()
                .map(|n| n.to_string())
                .chain(self.ucmd_names())
                .collect::<Vec<_>>();
            return Some(Cand {
                start,
                items: filter(names, rest, self.fuzzy(), false, false),
            });
        };
        let name = rest[..ws].trim_end_matches('!');
        let word = line.rfind(char::is_whitespace).map_or(0, |i| i + 1);
        let token = &line[word..];
        let done: Vec<&str> = rest[ws..][..rest[ws..].len() - token.len().min(rest[ws..].len())]
            .split_whitespace()
            .collect();
        let menu_cmd = super::script::cmdline::find_command(name.trim_end_matches('!'))
            .filter(|l| super::menu::is_menu_cmd(l) || matches!(*l, "emenu" | "popup"));
        let long = super::script::cmdline::find_command(name);
        let arg_at = line.len() - rest[ws..].trim_start_matches([' ', '\t']).len();
        let cand = if let Some(long) = menu_cmd {
            // The word is the menu path: its blanks are escaped, so it is not what follows the last blank.
            let at = line.len() - rest[ws..].trim_start_matches([' ', '\t']).len();
            let arg = &line[at..];
            let (off, items) = self.menu_complete(
                long,
                rest[..ws].ends_with('!'),
                arg,
                self.fuzzy(),
                self.buf.opts.ignorecase,
            )?;
            Cand {
                start: at + off,
                items,
            }
        } else if long == Some("command") {
            return self.command_candidates(line, arg_at);
        } else if long == Some("delcommand") && done.is_empty() {
            Cand {
                start: word,
                items: filter(self.ucmd_names(), token, self.fuzzy(), false, false),
            }
        } else if long.is_none() && name.starts_with(|c: char| c.is_ascii_uppercase()) {
            return self.ucmd_arg_candidates(name, line, arg_at, token, word);
        } else if ex::FILE_COMMANDS
            .iter()
            .any(|(short, long)| ex::abbr(name, short, long))
        {
            self.file_candidates(token, word)
        } else if ex::abbr(name, "se", "set") {
            self.set_candidates(token, word)
        } else if ex::abbr(name, "hi", "highlight") {
            self.highlight_candidates(token, word, &done)
        } else if ex::abbr(name, "colo", "colorscheme") && done.is_empty() {
            Cand {
                start: word,
                items: filter(self.color_scheme_names(), token, self.fuzzy(), false, false),
            }
        } else if ex::abbr(name, "b", "buffer") || ex::abbr(name, "bd", "bdelete") {
            self.buffer_candidates(token, word, false)
        } else if ex::abbr(name, "sy", "syntax") && done.is_empty() {
            Cand {
                start: word,
                items: filter(["on", "off"].map(String::from), token, false, false, false),
            }
        } else if ex::abbr(name, "mes", "messages") && done.is_empty() {
            Cand {
                start: word,
                items: filter(["clear".to_string()], token, false, false, false),
            }
        } else if ex::abbr(name, "vert", "vertical") && done.is_empty() {
            Cand {
                start: word,
                items: filter(
                    ["new", "resize", "split"].map(String::from),
                    token,
                    false,
                    false,
                    false,
                ),
            }
        } else {
            return None;
        };
        Some(cand)
    }
}

impl Editor {
    /// `set_context_in_user_cmd`: after `:command` (its argument starts at `at`), an attribute, the value of `-complete`,
    /// `-nargs` or `-addr`, the name of a user command, then a command.
    fn command_candidates(&self, line: &str, at: usize) -> Option<Cand> {
        use super::script::usercmd::{ADDR_NAMES, ATTRIBUTES, COMPLETE, is_prefix_of};
        let fuzzy = self.fuzzy();
        let sorted = |v: &[&str]| {
            let mut v: Vec<String> = v.iter().map(|s| s.to_string()).collect();
            v.sort();
            v
        };
        let mut p = at;
        while line[p..].starts_with('-') {
            p += 1;
            let Some(end) = line[p..].find([' ', '\t']).map(|i| p + i) else {
                // The cursor is in the attribute.
                let attr = &line[p..];
                let Some(eq) = attr.find('=') else {
                    return Some(Cand {
                        start: p,
                        items: filter(sorted(ATTRIBUTES), attr, fuzzy, false, false),
                    });
                };
                let pool = match &attr[..eq] {
                    a if is_prefix_of(a, "complete") => sorted(COMPLETE),
                    a if is_prefix_of(a, "nargs") => sorted(&["0", "1", "_", "*", "?", "+"]),
                    a if is_prefix_of(a, "addr") => sorted(ADDR_NAMES),
                    _ => return None,
                };
                return Some(Cand {
                    start: p + eq + 1,
                    items: filter(pool, &attr[eq + 1..], fuzzy, false, false),
                });
            };
            p = line.len() - line[end..].trim_start_matches([' ', '\t']).len();
        }
        match line[p..].find([' ', '\t']) {
            None => Some(Cand {
                start: p,
                items: filter(self.ucmd_names(), &line[p..], fuzzy, false, false),
            }),
            // The new command's definition is a command line of its own.
            Some(i) => {
                let q = line.len() - line[p + i..].trim_start_matches([' ', '\t']).len();
                let c = self.candidates_legacy(&line[q..])?;
                Some(Cand {
                    start: q + c.start,
                    items: c.items,
                })
            }
        }
    }

    /// The argument of the user command `name` by its `-complete` (`set_context_in_user_cmdarg`); `custom` and
    /// `customlist` are `ucmd_custom_candidates`.
    fn ucmd_arg_candidates(
        &self,
        name: &str,
        line: &str,
        arg_at: usize,
        token: &str,
        word: usize,
    ) -> Option<Cand> {
        let super::script::usercmd::Found::Cmd(uc, len) = self.find_ucmd(name) else {
            return None;
        };
        if len != name.len() {
            return None;
        }
        let kind = uc.compl?;
        if kind == "command" {
            let c = self.candidates_legacy(&line[arg_at..])?;
            return Some(Cand {
                start: arg_at + c.start,
                items: c.items,
            });
        }
        if let Some(items) = self.expand_generic(kind, token) {
            return Some(Cand { start: word, items });
        }
        self.ucmd_kind_candidates(kind, line, token, word)
    }

    /// The kinds of `-complete` that are not lists of names (`ExpandFromContext`): files, buffers, options, color schemes, menus.
    pub(in crate::editor) fn ucmd_kind_candidates(
        &self,
        kind: &str,
        line: &str,
        token: &str,
        word: usize,
    ) -> Option<Cand> {
        let fuzzy = self.fuzzy();
        Some(match kind {
            "file" | "dir" | "file_in_path" | "dir_in_path" | "shellcmdline" | "shellcmd" => {
                self.file_candidates(token, word)
            }
            "buffer" | "diff_buffer" => self.buffer_candidates(token, word, kind == "diff_buffer"),
            "option" => self.set_candidates(token, word),
            "color" => Cand {
                start: word,
                items: filter(self.color_scheme_names(), token, fuzzy, false, false),
            },
            "menu" => {
                let at = line.len() - token.len();
                let (off, items) =
                    self.menu_complete("menu", false, token, fuzzy, self.buf.opts.ignorecase)?;
                Cand {
                    start: at + off,
                    items,
                }
            }
            "command" => self.candidates_legacy(token)?,
            _ => return None,
        })
    }

    /// The kinds of `set_cmd_context` whose list needs `&mut self` (they search or call): `file_in_path`, `dir_in_path`, `findfunc`.
    /// `keep_all`: `WILD_KEEP_ALL` (`getcompletion()` without `filtered`): 'wildignore' and 'suffixes' are not applied to the list.
    pub(in crate::editor) fn path_candidates(
        &mut self,
        line: &str,
        keep_all: bool,
    ) -> Option<Cand> {
        let ctx = self.set_cmd_context(line);
        let start = ctx.start.min(line.len());
        self.path_kind_candidates(ctx.kind, &line[start..], start, keep_all)
    }

    /// `ExpandFromContext` of `EXPAND_FILES_IN_PATH`, `EXPAND_DIRS_IN_CDPATH` (`expand_wildcards` with `EW_PATH` or `EW_CDPATH` of the
    /// pattern with a `*` added) and `EXPAND_FINDFUNC` (the List 'findfunc' gives for the text as typed).
    pub(in crate::editor) fn path_kind_candidates(
        &mut self,
        kind: &str,
        token: &str,
        start: usize,
        keep_all: bool,
    ) -> Option<Cand> {
        use super::script::expand::{
            EW_ADDSLASH, EW_CDPATH, EW_DIR, EW_FILE, EW_KEEPALL, EW_NOERROR, EW_PATH, EW_SILENT,
        };
        let items = match kind {
            "findfunc" => {
                let list = self.call_findfunc(token, true).unwrap_or_default();
                list.into_iter()
                    .filter_map(|v| {
                        if let super::script::Value::Str(s) = v {
                            Some(s.to_string())
                        } else {
                            None
                        }
                    })
                    .collect()
            }
            "file_in_path" | "dir_in_path" => {
                let pat = unescape_fname(token);
                // `addstar`: no `*` after one, after `~` alone, a `$` in the tail or a backtick.
                let tail = &pat[pat.rfind('/').map_or(0, |i| i + 1)..];
                let star = !(pat.starts_with('~') && tail.len() == pat.len())
                    && !pat.ends_with('*')
                    && !tail.contains('$')
                    && !pat.contains('`');
                let pat = if star { format!("{pat}*") } else { pat };
                let base = EW_DIR
                    | EW_SILENT
                    | EW_NOERROR
                    | EW_ADDSLASH
                    | if keep_all { EW_KEEPALL } else { 0 };
                let flags = if kind == "file_in_path" {
                    base | EW_FILE | EW_PATH
                } else {
                    (base | EW_CDPATH) & !EW_FILE
                };
                self.expand_wildcards_eval(&pat, flags).unwrap_or_default()
            }
            // `EXPAND_TAGS`, `EXPAND_TAGS_LISTFILES`: `addstar` makes the pattern a regexp unless it is one (`/`).
            "tag" | "tag_listfiles" => {
                let pat = if token.starts_with('/') {
                    token.to_string()
                } else {
                    super::script::cmdexpand::addstar(token, false, false)
                };
                let found = self.expand_tags(kind == "tag", &pat);
                if kind == "tag_listfiles" {
                    self.tags.listfiles =
                        Some(found.iter().map(|f| (f.1.clone(), f.2.clone())).collect());
                }
                found.into_iter().map(|f| f.0).collect()
            }
            _ => return None,
        };
        Some(Cand { start, items })
    }

    /// `-complete=custom,{func}` and `customlist,{func}` of the user command on `line`: the function gets the word, the
    /// line and the cursor position; `custom` returns lines, kept when they start with the word, `customlist` a List
    /// taken as it is (`ExpandUserDefined`, `ExpandUserList`).
    pub(super) fn ucmd_custom_candidates(&mut self, line: &str) -> Option<Cand> {
        let start = line.find(|c: char| c.is_ascii_alphabetic())?;
        let rest = &line[start..];
        let ws = rest.find(char::is_whitespace)?;
        let name = rest[..ws].trim_end_matches('!');
        if super::script::cmdline::find_command(name).is_some()
            || !name.starts_with(|c: char| c.is_ascii_uppercase())
        {
            return None;
        }
        let super::script::usercmd::Found::Cmd(uc, len) = self.find_ucmd(name) else {
            return None;
        };
        let (kind, func) = (uc.compl?, uc.compl_arg.clone()?);
        if len != name.len() || !matches!(kind, "custom" | "customlist") {
            return None;
        }
        let word = line.rfind(char::is_whitespace).map_or(0, |i| i + 1);
        let lead = line[word..].to_string();
        let items = self
            .expand_user(kind == "customlist", &func, &lead, line, line.len())
            .unwrap_or_default();
        Some(Cand { start: word, items })
    }
}

// ---- state and keys ---------------------------------------------------------------------------

/// A completion going on: the candidates, which one the line shows, and the pieces of the line
/// around the word.
pub(super) struct Wild {
    pub items: Vec<String>,
    /// The candidate on the line; none while it shows the word (typed, or the longest prefix).
    pub sel: Option<usize>,
    /// First candidate drawn by the menu.
    pub top: usize,
    /// The line before the word, the word as typed, the word now, the line after the cursor.
    before: String,
    typed: String,
    word: String,
    after: String,
    /// Entry of `wildmode` the next press does.
    step: usize,
    /// The menu is up, or the list of matches is printed.
    pub menu: bool,
    pub list: bool,
    /// The names go on the line with a backslash before what the command line takes for something else: `Some(false)` file names,
    /// `Some(true)` the arguments of a shell command; none for the other kinds.
    escape: Option<bool>,
    /// The longest common text ignores case (`ExpandOne` with 'fileignorecase').
    fold: bool,
    /// `EXPAND_TAGS_LISTFILES`: the kind and the file of each item, listed with it.
    pub details: Option<Vec<(String, String)>>,
}

impl Wild {
    /// Byte of the line where the word starts.
    pub fn start(&self) -> usize {
        self.before.len()
    }
}

impl Editor {
    fn start_wild(&mut self) -> bool {
        let (line, pos) = (self.line_buf().clone(), self.line_pos);
        let c = if self.input_line.is_some() {
            self.input_candidates(&line[..pos])
        } else {
            self.ucmd_custom_candidates(&line[..pos])
                .or_else(|| self.path_candidates(&line[..pos], false))
                .or_else(|| self.candidates(&line[..pos]))
        };
        let details = self.tags.listfiles.take();
        let Some(mut c) = c.filter(|c| !c.items.is_empty()) else {
            return false;
        };
        let typed = line[c.start..pos].to_string();
        let escape = self.escape_of(&line[..pos]);
        let kind = match &self.input_line {
            Some(i) => i.complete.as_ref().map_or("", |c| c.0),
            None => self.set_cmd_context_at(&line[..pos]).0.kind,
        };
        let fold =
            super::script::expand::fic() && matches!(kind, "dir" | "file" | "shellcmd" | "buffer");
        // `ExpandEscape`: a backslash before what would end a tag name of `:tag`.
        if self.input_line.is_none() && self.set_cmd_context_at(&line[..pos]).0.kind == "tag" {
            for i in &mut c.items {
                *i = i.chars().fold(String::new(), |mut o, ch| {
                    if matches!(ch, '\\' | '|' | '"') {
                        o.push('\\');
                    }
                    o.push(ch);
                    o
                });
            }
        }
        self.wild = Some(Wild {
            items: c.items,
            sel: None,
            top: 0,
            before: line[..c.start].to_string(),
            word: typed.clone(),
            typed,
            after: line[pos..].to_string(),
            step: 0,
            menu: false,
            list: false,
            escape,
            fold,
            details,
        });
        true
    }

    /// The candidates for the line of `input()` by its `{completion}`: names of files complete the last word, the other kinds the line.
    fn input_candidates(&mut self, line: &str) -> Option<Cand> {
        let (kind, func) = self.input_line.as_ref()?.complete.clone()?;
        let file = matches!(
            kind,
            "file" | "dir" | "file_in_path" | "dir_in_path" | "shellcmd" | "shellcmdline"
        );
        let word = if file {
            line.rfind([' ', '\t']).map_or(0, |i| i + 1)
        } else {
            0
        };
        let token = &line[word..];
        if let (true, Some(f)) = (matches!(kind, "custom" | "customlist"), func) {
            let items = self
                .expand_user(kind == "customlist", &f, token, line, line.len())
                .unwrap_or_default();
            return Some(Cand { start: word, items });
        }
        if let Some(items) = self.expand_generic(kind, token) {
            return Some(Cand { start: word, items });
        }
        self.ucmd_kind_candidates(kind, line, token, word)
    }

    /// Puts the word of the completion on the line, the cursor after it.
    pub(super) fn wild_apply(&mut self) {
        let Some(w) = &self.wild else { return };
        // A match goes on the line with its escapes; the word as it was typed (Esc, `Ctrl+E`) as it was.
        let esc = |s: &str| {
            w.escape
                .map_or_else(|| s.to_string(), |shell| escape_fname(s, shell))
        };
        let word = match w.sel {
            Some(i) => esc(&w.items[i]),
            None if w.word == w.typed => w.typed.clone(),
            None => esc(&w.word),
        };
        let (head, line) = (
            format!("{}{word}", w.before),
            format!("{}{word}{}", w.before, w.after),
        );
        *self.line_buf() = line;
        self.line_pos = head.len();
    }

    /// The next (`back`: previous) candidate; the typed word comes between the last and the first.
    pub(super) fn wild_cycle(&mut self, back: bool) {
        let Some(w) = &mut self.wild else { return };
        let n = w.items.len();
        w.sel = match (w.sel, back) {
            (None, false) => Some(0),
            (None, true) => Some(n - 1),
            (Some(i), false) => (i + 1 < n).then_some(i + 1),
            (Some(i), true) => i.checked_sub(1),
        };
        if w.sel.is_none() {
            w.word = w.typed.clone();
        }
    }

    /// A press of `wildchar` (`back`: shifted): the first starts the completion, the next ones
    /// follow the entries of `wildmode`.
    fn wild_press(&mut self, back: bool) {
        if self.wild.is_none() && !self.start_wild() {
            return;
        }
        let steps = parse_mode(&self.buf.opts.wildmode).unwrap_or_else(|| {
            vec![Step {
                full: true,
                ..Step::default()
            }]
        });
        let step = self.wild.as_ref().map_or(0, |w| w.step);
        if let Some(w) = &mut self.wild {
            w.step += 1;
        }
        self.wild_step(&steps, step.min(steps.len() - 1), back, step == 0);
    }

    /// `wildtrigger()` (`f_wildtrigger`): a `K_WILD` key, a press of 'wildchar' by `command_line_wildchar_complete` that does not beep
    /// (`emsg_silent`). Nothing happens when keys are waiting, outside a command line, or with the menu up (`wild_menu_showing`,
    /// `cmdline_pum_active`); a command name not started yet is not completed (`from_wildtrigger_func`).
    pub(super) fn wild_trigger(&mut self) {
        let waiting =
            !self.tb.is_empty() || !self.scripts.feedq.is_empty() || !self.rest.is_empty();
        if !matches!(self.mode, Mode::Command(_))
            || self.input_line.is_some()
            || self.wild.as_ref().is_some_and(|w| w.menu)
            || waiting
        {
            return;
        }
        if self.wild.is_none() && !self.start_wild() {
            return;
        }
        let line = self.line_buf().clone();
        if self.wild.as_ref().is_some_and(|w| w.typed.is_empty())
            && self.set_cmd_context_at(&line[..self.line_pos]).0.kind == "command"
        {
            self.wild = None;
            return;
        }
        self.scripts.emsg_silent += 1;
        self.wild_press(false);
        self.scripts.emsg_silent -= 1;
    }

    /// `first`: the press that started the completion (`command_line_wildchar_complete` with no matches yet).
    fn wild_step(&mut self, steps: &[Step], at: usize, back: bool, first: bool) {
        let step = steps[at];
        let (n, fuzzy, menu) = (
            self.wild.as_ref().map_or(0, |w| w.items.len()),
            self.fuzzy(),
            self.buf.opts.wildmenu,
        );
        if n == 0 {
            return;
        }
        // `wim_noselect`, `wim_noinsert` (with 'wildmenu' only): `WILD_NOSELECT`/`WILD_NOINSERT` leave the line as typed, the menu is up
        // even for a single match, the first match chosen in it unless `noselect`.
        let quiet = first && menu && (step.noselect || step.noinsert);
        // A later press of such an entry without `full`, `longest` or `list`: nothing ("don't insert 'wildchar' now").
        if !first && (step.noselect || step.noinsert) && !(step.full || step.longest || step.list) {
            return;
        }
        if quiet && !step.longest {
            if let Some(w) = &mut self.wild {
                w.sel = (!step.noselect).then_some(0);
                (w.list, w.menu) = (step.list, !step.list);
            }
            return;
        }
        // A single match is the completion: the word is done, the next press starts afresh.
        if n == 1 {
            if let Some(w) = &mut self.wild {
                w.sel = Some(0);
            }
            self.wild_apply();
            self.wild = None;
            return;
        }
        let empty = step == Step::default();
        if step.list
            && let Some(w) = &mut self.wild
        {
            (w.list, w.menu) = (true, false);
        }
        if step.longest && !fuzzy {
            let Some(w) = &self.wild else { return };
            let common = common_prefix(&w.items, w.fold);
            let current = w.sel.map_or(&w.word, |i| &w.items[i]);
            if common.len() > current.len() {
                if let Some(w) = &mut self.wild {
                    (w.word, w.sel) = (common, None);
                    w.menu = (step.full || quiet) && menu && !step.list;
                }
                return self.wild_apply();
            }
            // `wim_longest` with no longer text and nothing to show in the next entry either: a beep.
            let next = steps[(at + 1).min(steps.len() - 1)];
            let full_next = next.full || next.noselect || next.noinsert;
            if !step.list && !(step.full && menu) && !quiet && !(next.list || (menu && full_next)) {
                self.vim_beep("wildmode");
            }
            // `showmatches` with `kOptWimFlagNoselect`: the menu, nothing chosen.
            if quiet {
                if let Some(w) = &mut self.wild {
                    (w.sel, w.menu) = (None, !step.list);
                }
                return;
            }
            // No longer a text: the next entry of `wildmode`.
            if !step.full && at + 1 < steps.len() {
                if let Some(w) = &mut self.wild {
                    w.step = at + 2;
                }
                return self.wild_step(steps, at + 1, back, first);
            }
        }
        if step.full || empty || (step.longest && fuzzy) {
            if empty {
                if let Some(w) = &mut self.wild {
                    w.sel = Some(0);
                }
            } else {
                self.wild_cycle(back);
            }
            if let Some(w) = &mut self.wild {
                w.menu = menu && !step.list && !empty;
            }
            self.wild_apply();
        }
    }

    /// `Ctrl+D`: the matches of the word before the cursor, listed.
    pub(super) fn wild_list(&mut self) {
        if self.start_wild()
            && let Some(w) = &mut self.wild
        {
            w.list = true;
        }
    }

    /// `Ctrl+A`: every match, separated by spaces.
    pub(super) fn wild_all(&mut self) {
        if self.start_wild()
            && let Some(w) = &mut self.wild
        {
            w.word = w.items.join(" ");
            w.sel = None;
            self.wild_apply();
        }
        self.wild = None;
    }

    /// `Ctrl+L`: the longest text the matches share.
    pub(super) fn wild_longest(&mut self) {
        if self.start_wild()
            && let Some(w) = &mut self.wild
        {
            let common = common_prefix(&w.items, w.fold);
            if common.len() > w.word.len() || w.items.len() == 1 {
                w.word = if w.items.len() == 1 {
                    w.items[0].clone()
                } else {
                    common
                };
                self.wild_apply();
            }
        }
        self.wild = None;
    }

    /// A key on the command line while it is completing or when it starts a completion. True when
    /// it was used up; otherwise a completion going on is over (what the line shows stays) and the key
    /// goes on as usual.
    pub(super) fn wild_key(&mut self, key: KeyEvent) -> bool {
        // The line of `input()` completes with its `{completion}`; without one a Tab is typed.
        if !matches!(self.mode, Mode::Command(_))
            || self
                .input_line
                .as_ref()
                .is_some_and(|i| i.complete.is_none())
        {
            self.wild = None;
            return false;
        }
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        let typed = !self.replaying && self.macro_depth == 0;
        let o = &self.buf.opts;
        // `Ctrl_Z` completes as 'wildcharm' does, whatever the options say.
        let press = (typed && key_is_num(o.wildchar, key))
            || (o.wildcharm != 0 && key_is_num(o.wildcharm, key))
            || key.code == KeyCode::BackTab
            || (ctrl && key.code == KeyCode::Char('z'));
        if press {
            // With nothing to complete the key is typed (a Tab is a Tab on the line).
            if self.wild.is_none() && !self.start_wild() {
                return false;
            }
            self.wild_press(key.code == KeyCode::BackTab);
            return true;
        }
        let Some(w) = &self.wild else { return false };
        let shown = w.menu;
        match key.code {
            KeyCode::Char('n') if ctrl => self.wild_cycle(false),
            KeyCode::Char('p') if ctrl => self.wild_cycle(true),
            KeyCode::Down if shown => self.wild_cycle(false),
            KeyCode::Up if shown => self.wild_cycle(true),
            KeyCode::Char('y') if ctrl => {
                // (`noinsert`: the match chosen in the menu is not on the line yet.)
                self.wild_apply();
                self.wild = None;
                return true;
            }
            KeyCode::Char('e') if ctrl => {
                if let Some(w) = &mut self.wild {
                    (w.sel, w.word) = (None, w.typed.clone());
                }
                self.wild_apply();
                self.wild = None;
                return true;
            }
            _ => {
                self.wild = None;
                return false;
            }
        }
        self.wild_apply();
        true
    }
}

/// `showmatches` of `EXPAND_TAGS_LISTFILES`: a title, then each tag on a row of its own with its kind and its file (`maxlen` is the widest
/// name), at most `rows` rows.
pub(super) fn listfiles_rows(
    items: &[String],
    details: &[(String, String)],
    width: usize,
    rows: usize,
) -> Vec<String> {
    let w = |s: &str| unicode_width::UnicodeWidthStr::width(s);
    let maxlen = items.iter().map(|i| w(i)).max().unwrap_or(0);
    let pad = |s: &mut String, col: usize| {
        let col = col.min(width.saturating_sub(1));
        while w(s) < col {
            s.push(' ');
        }
    };
    let mut out = Vec::new();
    let mut title = "tagname".to_string();
    pad(&mut title, maxlen.saturating_sub(3));
    title.push_str(" kind file");
    out.push(title);
    for (i, (kind, file)) in items.iter().zip(details) {
        let mut r = i.clone();
        pad(&mut r, maxlen + 1);
        r.push_str(kind);
        pad(&mut r, maxlen + 3);
        r.push_str(file);
        out.push(r);
    }
    // (The last rows are the ones left on the screen.)
    let skip = out.len().saturating_sub(rows);
    out.drain(..skip);
    out
}

/// Rows of `items` in columns, like `:ls` in vim: `width` cells wide, at most `rows` rows.
pub(super) fn list_rows(items: &[String], width: usize, rows: usize) -> Vec<String> {
    let col = items
        .iter()
        .map(|i| unicode_width::UnicodeWidthStr::width(i.as_str()))
        .max()
        .unwrap_or(0)
        + 2;
    let per_row = (width / col).max(1);
    let mut out: Vec<String> = items
        .chunks(per_row)
        .map(|row| {
            row.iter()
                .map(|i| {
                    format!(
                        "{i}{}",
                        " ".repeat(col - unicode_width::UnicodeWidthStr::width(i.as_str()))
                    )
                })
                .collect::<String>()
                .trim_end()
                .to_string()
        })
        .collect();
    out.truncate(rows);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A key with a code of its own as the number 'wildchar' holds, against the key the terminal reports.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn wildchar_keys_with_a_code_of_their_own() {
        use super::super::options::string_to_key;
        let k = |code, mods| KeyEvent::new(code, mods);
        let none = KeyModifiers::NONE;
        assert!(key_is_num(
            string_to_key("<F5>"),
            k(KeyCode::Function(5), none)
        ));
        assert!(!key_is_num(
            string_to_key("<F5>"),
            k(KeyCode::Function(6), none)
        ));
        assert!(key_is_num(
            string_to_key("<S-F5>"),
            k(KeyCode::Function(5), KeyModifiers::SHIFT)
        ));
        assert!(!key_is_num(
            string_to_key("<S-F5>"),
            k(KeyCode::Function(5), none)
        ));
        assert!(key_is_num(
            string_to_key("<C-Left>"),
            k(KeyCode::Left, KeyModifiers::CONTROL)
        ));
        assert!(key_is_num(string_to_key("<Up>"), k(KeyCode::Up, none)));
        assert!(key_is_num(
            string_to_key("<S-Tab>"),
            k(KeyCode::BackTab, KeyModifiers::SHIFT)
        ));
        assert!(key_is_num(string_to_key("<Tab>"), k(KeyCode::Tab, none)));
        assert!(key_is_num(string_to_key("<Del>"), k(KeyCode::Delete, none)));
        assert_eq!(
            string_to_key("<M-a>"),
            0,
            "a modifier that stays makes it no key"
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn modes_keys_globs_and_prefixes() {
        let s = |full, longest, list| Step {
            full,
            longest,
            list,
            ..Step::default()
        };
        assert_eq!(
            parse_mode("lastused"),
            Some(vec![Step {
                full: true,
                lastused: true,
                ..Step::default()
            }])
        );
        assert_eq!(parse_mode("full"), Some(vec![s(true, false, false)]));
        assert_eq!(
            parse_mode("longest:full,full"),
            Some(vec![s(true, true, false), s(true, false, false)])
        );
        assert_eq!(
            parse_mode("list:longest,list:full"),
            Some(vec![s(false, true, true), s(true, false, true)])
        );
        assert_eq!(parse_mode(""), Some(vec![Step::default()]));
        assert_eq!(
            parse_mode("noselect:full,noinsert"),
            Some(vec![
                Step {
                    full: true,
                    noselect: true,
                    ..Step::default()
                },
                Step {
                    noinsert: true,
                    ..Step::default()
                }
            ])
        );
        assert!(parse_mode("a,b,c,d,e").is_none() && parse_mode("fast").is_none());
        assert_eq!(parse_key("<Tab>"), Some((KeyCode::Tab, false)));
        assert_eq!(parse_key("<S-Tab>"), Some((KeyCode::BackTab, false)));
        assert_eq!(parse_key("<C-Z>"), Some((KeyCode::Char('z'), true)));
        assert_eq!(parse_key("26"), Some((KeyCode::Char('z'), true)));
        assert_eq!(parse_key("9"), Some((KeyCode::Tab, false)));
        assert_eq!(parse_key("120"), Some((KeyCode::Char('x'), false)));
        assert!(
            parse_key("<Foo>").is_none()
                && parse_key("zz").is_none()
                && parse_key("<C-ab>").is_none()
        );
        let g = |p: &str, t: &str| {
            glob(
                &p.chars().collect::<Vec<_>>(),
                &t.chars().collect::<Vec<_>>(),
            )
        };
        assert!(
            g("*.o", "a.o")
                && !g("*.o", "a.c")
                && g("a?c", "abc")
                && g("[a-c]x", "bx")
                && !g("[!a-c]x", "bx")
                && g("target/**", "target/debug/x")
                && g("[ab", "[ab")
        );
        assert!(
            !g("src/*", "src/a/b")
                && g("src/**", "src/a/b")
                && g("**/b", "src/a/b")
                && !g("a?c", "a/c")
                && g("*", "")
                && g("a**", "a")
        );
        assert!(
            ignored("*.o,*~", "src/", "a.o", false)
                && !ignored("*.o", "src/", "a.c", false)
                && ignored("src/*", "src/", "a.c", false)
                && ignored("*.O", "", "a.o", true)
                && !ignored("*.O", "", "a.o", false)
        );
        assert_eq!(
            common_prefix(&["foobar".into(), "foobaz".into(), "foo".into()], false),
            "foo"
        );
        assert_eq!(
            common_prefix(&["héllo".into(), "hélp".into()], false),
            "hél"
        );
        assert_eq!(common_prefix(&[], false), "");
        assert_eq!(common_prefix(&["Abc".into(), "aBd".into()], true), "Ab");
        let names = || ["alpha".to_string(), "beta".into(), "Alps".into()];
        assert_eq!(filter(names(), "al", false, false, false), ["alpha"]);
        assert_eq!(filter(names(), "al", false, false, true), ["alpha", "Alps"]);
        assert_eq!(filter(names(), "ph", false, true, false), ["alpha"]);
        assert_eq!(filter(names(), "apa", true, false, false), ["alpha"]);
        assert_eq!(filter(names(), "", true, false, false).len(), 3);
        assert_eq!(
            list_rows(
                &["a".into(), "bb".into(), "c".into(), "d".into(), "e".into()],
                12,
                9
            ),
            ["a   bb  c", "d   e"]
        );
        assert_eq!(
            list_rows(&["a".into(), "b".into(), "c".into()], 6, 2),
            ["a  b", "c"]
        );
    }
}
