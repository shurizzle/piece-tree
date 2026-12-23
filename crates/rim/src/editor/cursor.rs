//! `'guicursor'` (`parse_shape_opt` of `cursor_shape.c`): the shape of the cursor in each mode, as the number of `DECSCUSR`.

/// The modes of `shape_table`, in Neovim's order.
const MODES: [&str; 11] = ["n", "v", "i", "r", "c", "ci", "cr", "sm", "o", "ve", "t"];

pub const N: usize = 0;
pub const V: usize = 1;
pub const I: usize = 2;
pub const R: usize = 3;
pub const C: usize = 4;
pub const CI: usize = 5;
pub const CR: usize = 6;
pub const SM: usize = 7;
pub const O: usize = 8;
pub const VE: usize = 9;

/// One row of `shape_table` as 'guicursor' sets it (`cursorentry_T`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Entry {
    /// The `DECSCUSR` base: block 1, underline (`hor`) 3, bar (`ver`) 5.
    pub shape: u8,
    /// The `ver`/`hor` percentage of the cell: a terminal cannot ask for it, so it is kept for the option only.
    pub percentage: i64,
    pub blinkwait: i64,
    pub blinkon: i64,
    pub blinkoff: i64,
    /// The highlight group of the cursor (`id`), the one of `'langmap'` after a slash (`id_lm`) is made but never drawn.
    pub group: Option<String>,
    pub group_lm: Option<String>,
}

impl Entry {
    /// The number `Ss` is given: the shape, plus 1 when it does not blink (`blinkon` or `blinkoff` is 0), as `tui_set_mode`.
    pub fn ss(&self) -> u8 {
        self.shape + u8::from(self.blinkon == 0 || self.blinkoff == 0)
    }
}

/// What 'guicursor' says for each mode, none for an empty option, which leaves the terminal's cursor alone.
pub type Shapes = Option<[Entry; 11]>;

pub const DEFAULT: &str =
    "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t:block-blinkon500-blinkoff500-TermCursor";

/// `clear_shape_table`: block, no blinking, no group; what a mode keeps when 'guicursor' does not name it.
fn cleared() -> Entry {
    Entry {
        shape: 1,
        percentage: 0,
        blinkwait: 0,
        blinkon: 0,
        blinkoff: 0,
        group: None,
        group_lm: None,
    }
}

fn digits(b: &[u8], p: &mut usize) -> Option<i64> {
    let start = *p;
    while b.get(*p).is_some_and(u8::is_ascii_digit) {
        *p += 1;
    }
    (*p > start)
        .then(|| std::str::from_utf8(&b[start..*p]).ok()?.parse().ok())
        .flatten()
        .or((*p > start).then_some(i64::from(i32::MAX)))
}

/// What a part of an option does to the entries of its modes.
type Change = Box<dyn Fn(&mut Entry)>;

/// `STRNICMP(p, word, word.len()) == 0`.
fn starts(rest: &str, word: &str) -> bool {
    rest.len() >= word.len()
        && rest.is_char_boundary(word.len())
        && rest[..word.len()].eq_ignore_ascii_case(word)
}

/// Parses `value`; the error is the message of Neovim. `groups` gets the highlight groups `parse_shape_opt` makes, in its order: the
/// first round (the check) makes the ones before a `/` as it goes, the second (only for a good value) both of each part.
pub fn parse(value: &str, groups: &mut Vec<String>) -> Result<Shapes, &'static str> {
    let mut second: Vec<String> = Vec::new();
    let mut table: [Entry; 11] = std::array::from_fn(|_| cleared());
    let b = value.as_bytes();
    let mut found_ve = false;
    let mut part = 0;
    while part < b.len() {
        let end = b[part..]
            .iter()
            .position(|&c| c == b',')
            .map_or(b.len(), |i| part + i);
        let colon = b[part..end]
            .iter()
            .position(|&c| c == b':')
            .map(|i| part + i)
            .ok_or("E545: Missing colon")?;
        // The modes before the colon: `a` is all of them, one letter if a `-` or the colon follows it, else two.
        let mut idxs: Vec<usize> = Vec::new();
        let mut m = part;
        while m < colon {
            let len = if matches!(b.get(m + 1), Some(b'-' | b':')) {
                1
            } else {
                2
            };
            let name = value.get(m..m + len).ok_or("E546: Illegal mode")?;
            if len == 1 && name.eq_ignore_ascii_case("a") {
                idxs.extend(0..MODES.len());
            } else {
                found_ve |= name.eq_ignore_ascii_case("ve");
                idxs.push(
                    MODES
                        .iter()
                        .position(|n| n.len() == len && n.eq_ignore_ascii_case(name))
                        .or_else(|| {
                            (len == 1)
                                .then(|| {
                                    MODES.iter().position(|n| n[..1].eq_ignore_ascii_case(name))
                                })
                                .flatten()
                        })
                        .ok_or("E546: Illegal mode")?,
                );
            }
            m += len + 1;
        }
        let mut change: Vec<Change> = Vec::new();
        let mut p = colon + 1;
        while p < end {
            let rest = &value[p..end];
            if let Some(n) = ["ver", "hor", "blinkwait", "blinkon", "blinkoff"]
                .iter()
                .find(|n| starts(rest, n))
            {
                p += n.len();
                let v = digits(b, &mut p).ok_or("E548: Digit expected")?;
                match *n {
                    "ver" | "hor" => {
                        if v == 0 {
                            return Err("E549: Illegal percentage");
                        }
                        let shape = if *n == "ver" { 5 } else { 3 };
                        change.push(Box::new(move |e| (e.shape, e.percentage) = (shape, v)));
                    }
                    "blinkwait" => change.push(Box::new(move |e| e.blinkwait = v)),
                    "blinkon" => change.push(Box::new(move |e| e.blinkon = v)),
                    _ => change.push(Box::new(move |e| e.blinkoff = v)),
                }
            } else if starts(rest, "block") {
                p += 5;
                change.push(Box::new(|e| e.shape = 1));
            } else {
                // A highlight group, and maybe the one of 'langmap' after a slash (`group/langmap_group`): the first is the one drawn.
                let stop = rest.find('-').map_or(end, |i| p + i);
                let name = &value[p..stop];
                let (group, lm) = match name.split_once('/') {
                    Some((g, l)) => (g, l),
                    None => (name, name),
                };
                if name.contains('/') {
                    groups.push(group.to_string());
                    second.push(group.to_string());
                }
                second.push(lm.to_string());
                let (group, lm) = (
                    (!group.is_empty()).then(|| group.to_string()),
                    (!lm.is_empty()).then(|| lm.to_string()),
                );
                change.push(Box::new(move |e| {
                    (e.group, e.group_lm) = (group.clone(), lm.clone())
                }));
                p = stop;
            }
            if b.get(p) == Some(&b'-') {
                p += 1;
            }
        }
        for i in idxs {
            change.iter().for_each(|c| c(&mut table[i]));
        }
        part = end + 1;
    }
    groups.append(&mut second);
    if value.is_empty() {
        return Ok(None);
    }
    // Without a `ve` part, Visual with 'selection' exclusive looks like Visual.
    if !found_ve {
        table[VE] = table[V].clone();
    }
    Ok(Some(table))
}

/// How the cursor is colored (`tui_set_mode`): by the group of the mode.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Color {
    /// No group (or one with no settings): the terminal's own color.
    Default,
    /// A group, but the terminal is not given RGB colors (`'termguicolors'` off): the color is left as it is.
    Keep,
    /// `blend=100` hides the cursor, `reverse` gives the terminal's color back, else the `guibg` is the color.
    Group {
        invisible: bool,
        inverse: bool,
        bg: Option<(u8, u8, u8)>,
    },
}

/// What the terminal is told about the cursor in a mode.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Style {
    pub ss: u8,
    pub color: Color,
}

impl super::Editor {
    /// The cursor style of the mode `idx` of `shape_table`, none when 'guicursor' is empty.
    pub(super) fn cursor_style(&mut self, idx: usize) -> Option<Style> {
        let e = self.buf.opts.cursor_shapes.as_ref()?.get(idx)?.clone();
        let env = self.buf.opts.env();
        let color = match &e.group {
            None => Color::Default,
            Some(_) if !env.gui => Color::Keep,
            Some(g) => self.hl_groups.cursor_color(g),
        };
        Some(Style { ss: e.ss(), color })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn ss(v: &str, i: usize) -> u8 {
        parse(v, &mut Vec::new()).unwrap().unwrap()[i].ss()
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn the_default_is_a_steady_block_and_bar() {
        let s = parse(DEFAULT, &mut Vec::new()).unwrap().unwrap();
        assert_eq!(
            (
                s[N].ss(),
                s[V].ss(),
                s[C].ss(),
                s[I].ss(),
                s[R].ss(),
                s[O].ss()
            ),
            (2, 2, 2, 6, 4, 4)
        );
        // `ve` has its own part, `sm` is a block, `t` blinks and has a group.
        assert_eq!((s[VE].ss(), s[7].ss(), s[10].ss()), (6, 2, 1));
        assert_eq!(s[10].group.as_deref(), Some("TermCursor"));
        assert_eq!(
            (
                s[R].shape,
                s[R].percentage,
                s[10].blinkon,
                s[10].blinkoff,
                s[10].blinkwait
            ),
            (3, 20, 500, 500, 0)
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn what_is_given_overrides_and_the_rest_stays() {
        let s = parse(
            "a:hor10,i:ver50-blinkon300-blinkoff100,n:block-blinkon1",
            &mut Vec::new(),
        )
        .unwrap()
        .unwrap();
        // `n` has no `blinkoff`: steady.
        assert_eq!((s[N].ss(), s[V].ss(), s[I].ss()), (2, 4, 5));
        assert_eq!(s[I].percentage, 50);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn a_blink_needs_both_times() {
        assert_eq!(ss("n:blinkon5", N), 2);
        assert_eq!(ss("n:blinkoff5", N), 2);
        assert_eq!(ss("n:blinkon5-blinkoff5", N), 1);
        assert_eq!(ss("n:blinkon5-blinkoff0", N), 2);
        assert_eq!(ss("n:ver10-blinkwait5-blinkon5-blinkoff5", N), 5);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn visual_with_selection_exclusive_is_visual_unless_ve_is_given() {
        assert_eq!(ss("v:hor10", VE), 4);
        assert_eq!(ss("v:hor10,ve:ver10", VE), 6);
        assert_eq!(ss("a:ver10,v:block-blinkon1-blinkoff1", VE), 1);
        assert_eq!(ss("ve:ver10-blinkon1-blinkoff1,v:hor10", VE), 5);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn groups_are_kept_with_the_one_of_langmap() {
        let s = parse("n:block-Foo,i:ver10-Bar/Baz,v:Qux/", &mut Vec::new())
            .unwrap()
            .unwrap();
        assert_eq!(
            (s[N].group.as_deref(), s[N].group_lm.as_deref()),
            (Some("Foo"), Some("Foo"))
        );
        assert_eq!(
            (s[I].group.as_deref(), s[I].group_lm.as_deref()),
            (Some("Bar"), Some("Baz"))
        );
        assert_eq!(
            (s[V].group.as_deref(), s[V].group_lm.as_deref()),
            (Some("Qux"), None)
        );
        // A group after another part, and a later part that overrides it.
        assert_eq!(
            parse("n:Foo-block,n:Bar", &mut Vec::new())
                .unwrap()
                .unwrap()[N]
                .group
                .as_deref(),
            Some("Bar")
        );
        assert_eq!(
            parse("n:Foo-block,n:ver1", &mut Vec::new())
                .unwrap()
                .unwrap()[N]
                .group
                .as_deref(),
            Some("Foo")
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn errors_are_neovims() {
        for (v, e) in [
            ("block", "E545"),
            (",n:block", "E545"),
            ("x:block", "E546"),
            ("all:block", "E546"),
            ("n:ver", "E548"),
            ("n:blinkon-x", "E548"),
            ("n:ver0", "E549"),
        ] {
            assert!(parse(v, &mut Vec::new()).unwrap_err().starts_with(e), "{v}");
        }
        for v in [
            "n:",
            "n:ver101",
            "n-i:block-blinkon1-Foo/Bar",
            "n:block,",
            "n:block-",
            "n:blinkwait5",
            "n:hor20-blinkon1x",
            "a:block",
            "o-r:ver10",
            "i:ver25-Foo-bar",
        ] {
            assert!(parse(v, &mut Vec::new()).is_ok(), "{v}");
        }
        assert_eq!(parse("", &mut Vec::new()).unwrap(), None);
    }
}
