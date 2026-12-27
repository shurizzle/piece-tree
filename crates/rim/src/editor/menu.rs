//! Menus: a port of `menu.c` (`:menu` and its relatives, `:emenu`, `:menutranslate`, the data `menu_get()` and `menu_info()` give, the
//! names that the command line completes) and the default `PopUp` menu of Neovim's `_defaults.lua`. The pop-up itself is `popup.rs`.
//! Neovim keeps the menus in linked lists; here every level is a `Vec`, a position in the tree is a list of indexes.

use super::{
    Editor, Mode,
    mapping::{Keys, MKey, Remap, Repl, display_keys},
    messages::trans,
};

pub(super) const NORMAL: u32 = 1;
pub(super) const VISUAL: u32 = 1 << 1;
pub(super) const SELECT: u32 = 1 << 2;
pub(super) const OP_PENDING: u32 = 1 << 3;
pub(super) const INSERT: u32 = 1 << 4;
pub(super) const CMDLINE: u32 = 1 << 5;
pub(super) const TERMINAL: u32 = 1 << 6;
pub(super) const TIP: u32 = 1 << 7;
pub(super) const ALL_MODES: u32 = TIP - 1;
/// `MENU_MODES`: the modes of a menu, the one of its tip too.
const MODES: usize = 8;
/// The index of the mode of a tip in `Menu::strings`.
const TIP_INDEX: usize = 7;
/// `menu_mode_chars`: the character of each mode.
pub(super) const MODE_CHARS: [&str; MODES] = ["n", "v", "s", "o", "i", "c", "tl", "t"];
/// `MENUDEPTH`: the deepest menu.
const MENUDEPTH: usize = 10;

const CTRL_C: char = '\x03';
const CTRL_BSL: char = '\x1c';
const CTRL_O: char = '\x0f';
const CTRL_G: char = '\x07';

/// `vimmenu_T`.
#[derive(Clone, Debug)]
pub(super) struct Menu {
    /// The modes the menu is there for.
    pub modes: u32,
    /// The modes it is not disabled in.
    pub enabled: u32,
    /// The name, translated: with the `&` and the text after a Tab.
    pub name: String,
    /// The name shown: without them.
    pub dname: String,
    /// What the name was before `:menutranslate`.
    pub en_name: Option<String>,
    pub en_dname: Option<String>,
    /// The byte after the first `&`, 0 when there is none.
    pub mnemonic: u32,
    /// The text after a Tab.
    pub actext: Option<String>,
    pub priority: i64,
    /// What the item does in each mode.
    pub strings: [Option<Keys>; MODES],
    pub noremap: [Remap; MODES],
    pub silent: [bool; MODES],
    pub children: Vec<Menu>,
}

/// The menus of the editor and the translations of their names (`root_menu`, `menutrans_ga`).
#[derive(Default, Debug)]
pub(super) struct Menus {
    pub root: Vec<Menu>,
    /// `menutrans_T`: the English name, the same without `&`, the translated one.
    pub trans: Vec<(String, String, String)>,
}

/// `Menu`'s `Result`: the message of an error that stops the command.
type Res<T> = Result<T, String>;

/// The commands `ex_menu` runs: `:menu`, `:noremenu`, `:unmenu` and the ones of a mode (`:nmenu`, `:aunmenu`, `:tlnoremenu`...).
pub(super) fn is_menu_cmd(name: &str) -> bool {
    name.ends_with("menu") && name != "emenu"
}

/// `get_menu_cmd_modes`: the modes, the kind of right side (`:noremenu`) and whether it is an `:unmenu` for the command `cmd`.
pub(super) fn cmd_modes(cmd: &str, bang: bool) -> (u32, Remap, bool) {
    let mut chars = cmd.chars();
    let first = chars.next();
    let mut rest = chars.as_str();
    let modes = match first {
        Some('v') => VISUAL | SELECT,
        Some('x') => VISUAL,
        Some('s') => SELECT,
        Some('o') => OP_PENDING,
        Some('i') => INSERT,
        Some('t') => match rest.strip_prefix('l') {
            Some(r) => {
                rest = r;
                TERMINAL
            }
            None => TIP,
        },
        Some('c') => CMDLINE,
        Some('a') => INSERT | CMDLINE | NORMAL | VISUAL | SELECT | OP_PENDING,
        Some('n') if !rest.starts_with('o') => NORMAL,
        _ => {
            rest = cmd;
            if bang {
                INSERT | CMDLINE
            } else {
                NORMAL | VISUAL | SELECT | OP_PENDING
            }
        }
    };
    (
        modes,
        if rest.starts_with('n') {
            Remap::None
        } else {
            Remap::Yes
        },
        rest.starts_with('u'),
    )
}

/// `get_menu_mode_str`: what `menu_info()` calls the modes.
pub(super) fn mode_str(modes: u32) -> &'static str {
    let all = INSERT | CMDLINE | NORMAL | VISUAL | SELECT | OP_PENDING;
    if modes & all == all {
        return "a";
    }
    if modes & (NORMAL | VISUAL | SELECT | OP_PENDING) == NORMAL | VISUAL | SELECT | OP_PENDING {
        return " ";
    }
    if modes & (INSERT | CMDLINE) == INSERT | CMDLINE {
        return "!";
    }
    if modes & (VISUAL | SELECT) == VISUAL | SELECT {
        return "v";
    }
    for (bit, s) in [
        (VISUAL, "x"),
        (SELECT, "s"),
        (OP_PENDING, "o"),
        (INSERT, "i"),
        (TERMINAL, "tl"),
        (CMDLINE, "c"),
        (NORMAL, "n"),
        (TIP, "t"),
    ] {
        if modes & bit != 0 {
            return s;
        }
    }
    ""
}

/// `menu_name_skip`: the first element of the path `name` with its `\` and Ctrl-V taken out, and what is after the `.` that ends it.
fn name_skip(name: &str) -> (String, &str) {
    let mut part = String::new();
    let mut it = name.char_indices();
    while let Some((i, c)) = it.next() {
        match c {
            '.' => return (part, &name[i + 1..]),
            '\\' | '\x16' => match it.next() {
                Some((_, n)) => part.push(n),
                None => break,
            },
            c => part.push(c),
        }
    }
    (part, "")
}

/// `menu_namecmp`: equal up to a Tab.
fn namecmp(name: &str, other: &str) -> bool {
    name.split('\t').next() == other.split('\t').next()
}

/// `menu_name_equal`: `name` is the name of `menu`, with or without the `&`, translated or not.
fn name_equal(name: &str, menu: &Menu) -> bool {
    if let (Some(en), Some(en_d)) = (&menu.en_name, &menu.en_dname)
        && (namecmp(name, en) || namecmp(name, en_d))
    {
        return true;
    }
    namecmp(name, &menu.name) || namecmp(name, &menu.dname)
}

/// `menu_text`: the text without the part after a Tab and the `&`, the mnemonic, the text after the Tab.
fn menu_text(s: &str) -> (String, u32, Option<String>) {
    let (text, actext) = match s.split_once('\t') {
        Some((t, a)) => (t, Some(a.to_string())),
        None => (s, None),
    };
    let (mut out, mut mnemonic) = (String::new(), 0);
    let mut chars = text.chars().peekable();
    while let Some(c) = chars.next() {
        match (c, chars.peek().copied()) {
            ('&', Some(n)) => {
                if n != '&' {
                    mnemonic = u32::from(n.to_string().as_bytes()[0]);
                }
                chars.next();
                out.push(n);
            }
            (c, _) => out.push(c),
        }
    }
    (out, mnemonic, actext)
}

fn is_popup(name: &str) -> bool {
    name.starts_with("PopUp")
}

/// `menu_is_menubar`: a name that can be in the menu bar.
fn is_menubar(name: &str) -> bool {
    !is_popup(name)
        && !name.starts_with("ToolBar")
        && !name.starts_with("WinBar")
        && !name.starts_with(']')
}

/// `menu_is_separator`: a name that starts and ends with `-`.
pub(super) fn is_separator(name: &str) -> bool {
    name.starts_with('-') && name.ends_with('-')
}

/// `menu_is_hidden`: `]` first, or one of the menus of the pop-up (`PopUpn`...).
pub(super) fn is_hidden(name: &str) -> bool {
    name.starts_with(']') || (is_popup(name) && name.len() > 5)
}

/// `popup_mode_name`: `PopUp.Cut` for the mode `idx` is `PopUpn.Cut`.
fn popup_mode_name(name: &str, idx: usize) -> String {
    let at = 5.min(name.len());
    format!("{}{}{}", &name[..at], MODE_CHARS[idx], &name[at..])
}

/// `menu_translate_tab_and_shift`: the menu path of the argument with a `<Tab>` made a Tab, and the rest of the argument.
fn translate_tab(arg: &str) -> (String, &str) {
    let mut path = String::new();
    let mut i = 0;
    while let Some(c) = arg[i..].chars().next() {
        if c == ' ' || c == '\t' {
            break;
        }
        if (c == '\\' || c == '\x16') && i + 1 < arg.len() {
            path.push(c);
            i += 1;
            let n = arg[i..].chars().next().unwrap_or(' ');
            path.push(n);
            i += n.len_utf8();
        } else if arg
            .get(i..i + 5)
            .is_some_and(|t| t.eq_ignore_ascii_case("<TAB>"))
        {
            path.push('\t');
            i += 5;
        } else {
            path.push(c);
            i += c.len_utf8();
        }
    }
    (path, arg[i..].trim_start_matches([' ', '\t']))
}

/// The nodes of the tree along `path`: the list the last index is in.
fn list_at<'a>(root: &'a mut Vec<Menu>, path: &[usize]) -> &'a mut Vec<Menu> {
    let mut list = root;
    for &i in path {
        list = &mut list[i].children;
    }
    list
}

fn find_in<'a>(root: &'a [Menu], path: &[usize]) -> Option<&'a Menu> {
    let (&last, parents) = path.split_last()?;
    let mut list = root;
    for &i in parents {
        list = &list.get(i)?.children;
    }
    list.get(last)
}

/// `menutrans_lookup`: the translation of the name, as it is or without its `&`.
fn trans_lookup(trans: &[(String, String, String)], name: &str) -> Option<String> {
    if let Some((_, _, to)) = trans
        .iter()
        .find(|(from, _, _)| from.eq_ignore_ascii_case(name))
    {
        return Some(to.clone());
    }
    let dname = menu_text(name).0;
    trans
        .iter()
        .find(|(_, noamp, _)| noamp.eq_ignore_ascii_case(&dname))
        .map(|(_, _, to)| to.clone())
}

const E_NOT_SUBMENU: &str = "E327: Part of menu-item path is not sub-menu";
const E_OTHER_MODE: &str = "E328: Menu only exists in another mode";

fn e_no_menu(name: &str) -> String {
    format!("E329: No menu \"{name}\"")
}

impl Menus {
    /// `find_menu`: the position of the menu the path says, that exists in `modes`.
    fn find(&self, path_name: &str, modes: u32) -> Res<Vec<usize>> {
        let mut list: &[Menu] = &self.root;
        let (mut name, mut path) = (path_name.to_string(), Vec::new());
        while !name.is_empty() {
            let (part, rest) = name_skip(&name);
            let Some(i) = list.iter().position(|m| name_equal(&part, m)) else {
                return Err(e_no_menu(&part));
            };
            let m = &list[i];
            if !rest.is_empty() && m.children.is_empty() {
                return Err(E_NOT_SUBMENU.into());
            }
            if m.modes & modes == 0 {
                return Err(E_OTHER_MODE.into());
            }
            path.push(i);
            if rest.is_empty() {
                return Ok(path);
            }
            (list, name) = (&m.children, rest.to_string());
        }
        Ok(path)
    }

    /// `menu_get`: the item `find_menu` finds, the error it gives otherwise.
    pub(super) fn find_for_get(&self, path_name: &str, modes: u32) -> Res<&Menu> {
        let path = self.find(path_name, modes)?;
        find_in(&self.root, &path).ok_or_else(String::new)
    }

    /// `f_menu_info`: the item the path leads to, or the first one for an empty path; none when there is not.
    pub(super) fn find_for_info(&self, path_name: &str) -> Option<&Menu> {
        let mut list: &[Menu] = &self.root;
        let mut name = path_name.to_string();
        let mut menu = list.first();
        while !name.is_empty() {
            let (part, rest) = name_skip(&name);
            menu = list.iter().find(|m| name_equal(&part, m));
            let m = menu?;
            if rest.is_empty() {
                break;
            }
            (list, name) = (&m.children, rest.to_string());
        }
        menu
    }

    /// `menu_find`: the sub-menu a path leads to (`:popup`).
    pub(super) fn find_submenu(&self, path_name: &str) -> Res<&Menu> {
        let mut list: &[Menu] = &self.root;
        let mut name = path_name.to_string();
        while !name.is_empty() {
            let (part, rest) = name_skip(&name);
            let Some(m) = list.iter().find(|m| name_equal(&part, m)) else {
                break;
            };
            if m.children.is_empty() {
                return Err(if rest.is_empty() {
                    "E336: Menu path must lead to a sub-menu"
                } else {
                    E_NOT_SUBMENU
                }
                .into());
            }
            if rest.is_empty() {
                return Ok(m);
            }
            (list, name) = (&m.children, rest.to_string());
        }
        Err("E337: Menu not found - check menu names".into())
    }

    /// `menu_getbyname`: the item a path leads to (`:emenu`); the messages of what went wrong (E327 is followed by E334).
    fn by_name(&self, path_name: &str) -> Result<&Menu, Vec<String>> {
        let mut list: &[Menu] = &self.root;
        let mut name = path_name.to_string();
        // No name at all is the first menu.
        if name.is_empty() {
            return self
                .root
                .first()
                .ok_or_else(|| vec![format!("E334: Menu not found: {path_name}")]);
        }
        loop {
            let (part, rest) = name_skip(&name);
            let not_found = format!("E334: Menu not found: {path_name}");
            let Some(m) = list.iter().find(|m| name_equal(&part, m)) else {
                return Err(vec![not_found]);
            };
            if rest.is_empty() && !m.children.is_empty() {
                return Err(vec!["E333: Menu path must lead to a menu item".into()]);
            }
            if !rest.is_empty() && m.children.is_empty() {
                return Err(vec![E_NOT_SUBMENU.into(), not_found]);
            }
            if rest.is_empty() {
                return Ok(m);
            }
            (list, name) = (&m.children, rest.to_string());
        }
    }

    /// `add_menu_path`: adds the item for the modes, or changes it; the `PopUp` ones are done by the caller.
    fn add(
        &mut self,
        menu_path: &str,
        modes: u32,
        noremap: Remap,
        silent: bool,
        pri: &[i64; MENUDEPTH + 1],
        call: &Keys,
    ) -> Res<()> {
        let mut path: Vec<usize> = Vec::new();
        let result = self.add_in(menu_path, modes, noremap, silent, pri, call, &mut path);
        if result.is_err() {
            // An empty sub-menu that was made before the error goes away, and the ones above it that are empty then.
            while let Some(&i) = path.last() {
                if !list_at(&mut self.root, &path[..path.len() - 1])[i]
                    .children
                    .is_empty()
                {
                    break;
                }
                path.pop();
                list_at(&mut self.root, &path).remove(i);
            }
        }
        result
    }

    #[allow(clippy::too_many_arguments)]
    fn add_in(
        &mut self,
        menu_path: &str,
        modes: u32,
        noremap: Remap,
        silent: bool,
        pri: &[i64; MENUDEPTH + 1],
        call: &Keys,
        path: &mut Vec<usize>,
    ) -> Res<()> {
        let amenu = modes & (NORMAL | INSERT) == NORMAL | INSERT;
        let mut rest = menu_path.to_string();
        let mut pri_idx = 0;
        while !rest.is_empty() {
            let (raw, next) = name_skip(&rest);
            let (en_name, name) = match trans_lookup(&self.trans, &raw) {
                Some(to) => (Some(raw), to),
                None => (None, raw),
            };
            let dname = menu_text(&name).0;
            if dname.is_empty() {
                return Err("E792: Empty menu name".into());
            }
            let depth = path.len();
            let list = list_at(&mut self.root, path);
            let mut lower = 0;
            let mut found = None;
            for (i, m) in list.iter().enumerate() {
                if name_equal(&name, m) || name_equal(&dname, m) {
                    if next.is_empty() && !m.children.is_empty() {
                        return Err("E330: Menu path must not lead to a sub-menu".into());
                    }
                    if !next.is_empty() && m.children.is_empty() {
                        return Err(E_NOT_SUBMENU.into());
                    }
                    found = Some(i);
                    break;
                }
                // The place for a new one: after the last that has a lower or the same priority (not counting what is not in the menu bar).
                if (depth > 0 || is_menubar(&m.name)) && m.priority <= pri[pri_idx] {
                    lower = i + 1;
                }
            }
            let idx = match found {
                Some(i) => {
                    list[i].modes |= modes;
                    list[i].enabled |= modes;
                    i
                }
                None => {
                    if next.is_empty() && depth == 0 {
                        return Err("E331: Must not add menu items directly to menu bar".into());
                    }
                    if is_separator(&dname) && !next.is_empty() {
                        return Err("E332: Separator cannot be part of a menu path".into());
                    }
                    let (dname, mnemonic, actext) = menu_text(&name);
                    list.insert(
                        lower,
                        Menu {
                            modes,
                            enabled: ALL_MODES,
                            dname,
                            en_dname: en_name.as_deref().map(|n| menu_text(n).0),
                            en_name,
                            name,
                            mnemonic,
                            actext,
                            priority: pri[pri_idx],
                            strings: Default::default(),
                            noremap: [Remap::Yes; MODES],
                            silent: [false; MODES],
                            children: Vec::new(),
                        },
                    );
                    lower
                }
            };
            path.push(idx);
            rest = next.to_string();
            if pri[pri_idx + 1] != -1 {
                pri_idx += 1;
            }
        }
        let Some(&last) = path.last() else {
            return Ok(());
        };
        let menu = &mut list_at(&mut self.root, &path[..path.len() - 1])[last];
        for i in 0..MODES {
            if modes & (1 << i) == 0 {
                continue;
            }
            // `:amenu` makes the item work from every mode: the commands that cannot are left first.
            let (c, d) = match 1 << i {
                VISUAL | SELECT | OP_PENDING | CMDLINE if amenu && !call.is_empty() => {
                    (Some(CTRL_C), None)
                }
                INSERT if amenu && !call.is_empty() => (Some(CTRL_BSL), Some(CTRL_O)),
                _ => (None, None),
            };
            menu.strings[i] = Some(match c {
                Some(c) => {
                    let mut keys = vec![MKey::ch(c)];
                    keys.extend(d.map(MKey::ch));
                    keys.extend(call.iter().copied());
                    if c == CTRL_C {
                        keys.extend([MKey::ch(CTRL_BSL), MKey::ch(CTRL_G)]);
                    }
                    keys
                }
                None => call.clone(),
            });
            menu.noremap[i] = noremap;
            menu.silent[i] = silent;
        }
        Ok(())
    }

    /// `menu_enable_recurse`: enables or disables the item the path leads to, or all of them when it is empty.
    fn enable(list: &mut [Menu], name: &str, modes: u32, enable: bool) -> Res<()> {
        if list.is_empty() {
            return Ok(());
        }
        let (part, rest) = name_skip(name);
        let all = part.is_empty() || part.starts_with('*');
        let mut found = false;
        for m in list.iter_mut() {
            if all || name_equal(&part, m) {
                found = true;
                if !rest.is_empty() {
                    if m.children.is_empty() {
                        return Err(E_NOT_SUBMENU.into());
                    }
                    Self::enable(&mut m.children, rest, modes, enable)?;
                } else if enable {
                    m.enabled |= modes;
                } else {
                    m.enabled &= !modes;
                }
                if !all {
                    break;
                }
            }
        }
        if !all && !found {
            return Err(e_no_menu(&part));
        }
        Ok(())
    }

    /// `remove_menu`: removes the modes from the item the path leads to (all of them when it is empty); it goes when it has no mode left.
    /// `silent`: the errors are not given.
    fn remove(list: &mut Vec<Menu>, name: &str, modes: u32, silent: bool) -> Res<()> {
        if list.is_empty() {
            return Ok(());
        }
        let fail = |m: String| Err(if silent { String::new() } else { m });
        let (part, rest) = name_skip(name);
        let mut i = 0;
        let mut found = None;
        while i < list.len() {
            if part.is_empty() || name_equal(&part, &list[i]) {
                if !rest.is_empty() && list[i].children.is_empty() {
                    return fail(E_NOT_SUBMENU.into());
                }
                if list[i].modes & modes != 0 {
                    Self::remove(&mut list[i].children, rest, modes, silent)?;
                } else if !part.is_empty() {
                    return fail(E_OTHER_MODE.into());
                }
                if !part.is_empty() {
                    found = Some(i);
                    break;
                }
                list[i].modes &= !modes;
                if modes & TIP != 0 {
                    list[i].strings[TIP_INDEX] = None;
                }
                if list[i].modes & ALL_MODES == 0 {
                    list.remove(i);
                } else {
                    i += 1;
                }
            } else {
                i += 1;
            }
        }
        if !part.is_empty() {
            let Some(i) = found else {
                return fail(e_no_menu(&part));
            };
            // The modes of the item are what its children have left.
            let m = &mut list[i];
            m.modes &= !modes;
            let from_children = m.children.iter().fold(0, |a, c| a | c.modes);
            m.modes |= from_children;
            if modes & TIP != 0 {
                m.strings[TIP_INDEX] = None;
            }
            if m.modes & ALL_MODES == 0 {
                list.remove(i);
            }
        }
        Ok(())
    }

    /// `show_menus_recursive`: the lines that list `menu`, or all the menus when there is none.
    fn show_rec(
        menu: Option<&Menu>,
        children: &[Menu],
        modes: u32,
        depth: usize,
        out: &mut Vec<String>,
    ) {
        if let Some(m) = menu {
            if m.modes & modes == 0 {
                return;
            }
            let mut row = "  ".repeat(depth);
            if m.priority != 0 {
                row.push_str(&format!("{} ", m.priority));
            }
            row.push_str(&trans(&m.name, false));
            out.push(row);
            if m.children.is_empty() {
                for bit in 0..MODES {
                    if m.modes & modes & (1 << bit) == 0 {
                        continue;
                    }
                    let mut row = "  ".repeat(depth + 2);
                    row.push_str(MODE_CHARS[bit]);
                    row.push(match m.noremap[bit] {
                        Remap::None => '*',
                        Remap::Script => '&',
                        Remap::Yes => ' ',
                    });
                    row.push(if m.silent[bit] { 's' } else { ' ' });
                    row.push(if m.modes & m.enabled & (1 << bit) == 0 {
                        '-'
                    } else {
                        ' '
                    });
                    row.push(' ');
                    match m.strings[bit].as_deref() {
                        Some(keys) if !keys.is_empty() => row.push_str(&display_keys(keys, false)),
                        _ => row.push_str("<Nop>"),
                    }
                    out.push(row);
                }
                return;
            }
        }
        let (list, depth) = match menu {
            Some(m) => (&m.children[..], depth + 1),
            None => (children, depth),
        };
        for m in list.iter().filter(|m| !is_hidden(&m.dname)) {
            Self::show_rec(Some(m), &[], modes, depth, out);
        }
    }
}

impl Editor {
    /// The error of a menu command is a message of its own (`emsg`), without the command line after it; none for the empty one of a silent error.
    pub(super) fn menu_emsg(&mut self, r: Res<()>) {
        if let Err(m) = r
            && !m.is_empty()
        {
            self.error(m);
        }
    }

    /// `:menu` and the commands like it (`ex_menu`). `cmd` is the name of the command, `line2` its range (the priority).
    pub(super) fn ex_menu(
        &mut self,
        cmd: &str,
        bang: bool,
        addr_count: u32,
        line2: i64,
        arg: &str,
    ) -> Res<()> {
        let (modes, mut noremap, unmenu) = cmd_modes(cmd, bang);
        let mut arg = arg;
        let mut silent = false;
        loop {
            if let Some(r) = arg.strip_prefix("<script>") {
                noremap = Remap::Script;
                arg = r.trim_start_matches([' ', '\t']);
            } else if let Some(r) = arg.strip_prefix("<silent>") {
                silent = true;
                arg = r.trim_start_matches([' ', '\t']);
            } else if let Some(r) = arg.strip_prefix("<special>") {
                arg = r.trim_start_matches([' ', '\t']);
            } else {
                break;
            }
        }
        // `icon=` is parsed and nothing more.
        if let Some(r) = arg.strip_prefix("icon=") {
            let mut it = r.char_indices();
            let mut end = r.len();
            while let Some((i, c)) = it.next() {
                match c {
                    '\\' => {
                        it.next();
                    }
                    ' ' => {
                        end = i + 1;
                        break;
                    }
                    _ => {}
                }
            }
            arg = r[end.min(r.len())..].trim_start_matches([' ', '\t']);
        }
        // Priorities: digits and dots before a blank.
        let mut pri = [500i64; MENUDEPTH + 1];
        pri[MENUDEPTH] = -1;
        let numeric = arg
            .chars()
            .take_while(|c| c.is_ascii_digit() || *c == '.')
            .count();
        if arg[numeric..].starts_with([' ', '\t']) {
            let mut r = arg;
            let mut i = 0;
            while i < MENUDEPTH && !r.starts_with([' ', '\t']) && !r.is_empty() {
                let digits = r.chars().take_while(char::is_ascii_digit).count();
                let n: i64 = r[..digits].parse().unwrap_or(0);
                pri[i] = if n == 0 { 500 } else { n };
                r = &r[digits..];
                r = r.strip_prefix('.').unwrap_or(r);
                i += 1;
            }
            arg = r.trim_start_matches([' ', '\t']);
        } else if addr_count > 0 && line2 != 0 {
            pri[0] = line2;
        }
        // `enable` and `disable`.
        let mut enable = None;
        for (word, on) in [("enable", true), ("disable", false)] {
            if let Some(r) = arg.strip_prefix(word)
                && r.starts_with([' ', '\t'])
            {
                enable = Some(on);
                arg = r.trim_start_matches([' ', '\t']);
                break;
            }
        }
        if arg.is_empty() {
            return self.show_menus("", modes);
        }
        if arg.starts_with('.') {
            return Err(format!("E475: Invalid argument: {arg}"));
        }
        let (menu_path, map_to) = translate_tab(arg);
        if map_to.is_empty() && !unmenu && enable.is_none() {
            return self.show_menus(&menu_path, modes);
        }
        if !map_to.is_empty() && (unmenu || enable.is_some()) {
            return Err(format!("E488: Trailing characters: {map_to}"));
        }
        let popup = |path: &str| {
            if is_popup(path) {
                (0..TIP_INDEX)
                    .filter(|i| modes & (1 << i) != 0)
                    .map(|i| popup_mode_name(path, i))
                    .collect()
            } else {
                Vec::new()
            }
        };
        if let Some(on) = enable {
            let path = if menu_path == "*" { "" } else { &menu_path };
            // Each copy gives its own error.
            for p in popup(path) {
                let r = Menus::enable(&mut self.menus.root, &p, ALL_MODES, on);
                self.menu_emsg(r);
            }
            return Menus::enable(&mut self.menus.root, path, modes, on);
        }
        if unmenu {
            let path = if menu_path == "*" { "" } else { &menu_path };
            for p in popup(path) {
                let _ = Menus::remove(&mut self.menus.root, &p, ALL_MODES, true);
            }
            return Menus::remove(&mut self.menus.root, path, modes, false);
        }
        let call: Keys = if map_to.eq_ignore_ascii_case("<nop>") {
            Vec::new()
        } else if modes & TIP != 0 {
            map_to.chars().map(MKey::ch).collect()
        } else {
            self.replace_termcodes(
                map_to,
                Repl {
                    do_lt: true,
                    from_part: false,
                    special: false,
                    no_simplify: false,
                },
            )?
            .0
        };
        self.menus
            .add(&menu_path, modes, noremap, silent, &pri, &call)?;
        // Each mode has a copy in its own `PopUp` menu (`PopUpn`, `PopUpv`...).
        for p in popup(&menu_path) {
            self.menus.add(&p, modes, noremap, silent, &pri, &call)?;
        }
        Ok(())
    }

    /// `show_menus`: the menu the path leads to, or all of them, as `:menu` lists them.
    fn show_menus(&mut self, path_name: &str, modes: u32) -> Res<()> {
        let mut rows = vec!["--- Menus ---".to_string()];
        if path_name.is_empty() {
            Menus::show_rec(None, &self.menus.root, modes, 0, &mut rows);
        } else {
            let path = self.menus.find(path_name, modes)?;
            Menus::show_rec(find_in(&self.menus.root, &path), &[], modes, 0, &mut rows);
        }
        self.info_rows_each_after_nl(rows);
        Ok(())
    }

    /// `:menutranslate` (`ex_menutranslate`).
    pub(super) fn ex_menutranslate(&mut self, arg: &str) -> Res<()> {
        if let Some(r) = arg.strip_prefix("clear")
            && (r.trim_start_matches([' ', '\t']).is_empty()
                || r.trim_start_matches([' ', '\t']).starts_with(['|', '"']))
        {
            self.menus.trans.clear();
            return Ok(());
        }
        let skip_part = |s: &str| {
            let mut it = s.char_indices();
            while let Some((i, c)) = it.next() {
                match c {
                    '.' | ' ' | '\t' => return i,
                    '\\' | '\x16' if s[i + 1..].chars().next().is_some() => {
                        it.next();
                    }
                    _ => {}
                }
            }
            s.len()
        };
        let end = skip_part(arg);
        let (from, rest) = (&arg[..end], arg[end..].trim_start_matches([' ', '\t']));
        let to_end = skip_part(rest);
        if to_end == 0 {
            return Err("E474: Invalid argument".into());
        }
        let unescape = |s: &str| {
            let mut out = String::new();
            let mut it = s.chars();
            while let Some(c) = it.next() {
                if c == '.' {
                    out.push(c);
                    out.extend(it);
                    break;
                }
                out.push(if c == '\\' { it.next().unwrap_or(c) } else { c });
            }
            out
        };
        let from_noamp = menu_text(from).0;
        let (from, to) = (
            unescape(&translate_tab(from).0),
            unescape(&translate_tab(&rest[..to_end]).0),
        );
        self.menus.trans.push((from, from_noamp, to));
        Ok(())
    }

    /// `get_menu_mode`: the index of the mode menus are used in now, none for a mode they have nothing for.
    pub(super) fn menu_mode(&self) -> Option<usize> {
        Some(match self.mode {
            Mode::Visual(_) => 1,
            Mode::Insert => 4,
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => 5,
            _ if super::parse::op_pending(&self.npending()) => 3,
            Mode::Normal => 0,
            _ => return None,
        })
    }

    /// `:emenu` (`ex_emenu`).
    pub(super) fn ex_emenu(&mut self, arg: &str, range: Option<(i64, i64)>) -> Res<()> {
        let mut arg = arg;
        let mut mode_idx = None;
        let b = arg.as_bytes();
        if b.len() >= 2 && matches!(b[1], b' ' | b'\t') {
            mode_idx = Some(match b[0] {
                b'n' => 0,
                b'v' => 1,
                b's' => 2,
                b'o' => 3,
                b't' => 6,
                b'i' => 4,
                b'c' => 5,
                _ => return Err(format!("E475: Invalid argument: {arg}")),
            });
            arg = arg[2..].trim_start_matches([' ', '\t']);
        }
        let menu = match self.menus.by_name(arg) {
            Ok(m) => m.clone(),
            Err(mut msgs) => {
                let last = msgs.pop().unwrap_or_default();
                for m in msgs {
                    self.error(m);
                }
                return Err(last);
            }
        };
        self.execute_menu(&menu, mode_idx, true, range)
    }

    /// `execute_menu`: runs what the item does in the mode (`from_ex`: for `:emenu`, which may have a range that makes a Visual area).
    pub(super) fn execute_menu(
        &mut self,
        menu: &Menu,
        mode_idx: Option<usize>,
        from_ex: bool,
        range: Option<(i64, i64)>,
    ) -> Res<()> {
        let mut idx = mode_idx;
        if idx.is_none() {
            if matches!(
                self.mode,
                Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
            ) {
                idx = Some(5);
            } else if matches!(self.mode, Mode::Visual(_)) {
                idx = Some(1);
            } else if self.mode == Mode::Insert || self.insert_one.is_some() {
                idx = Some(4);
            } else if let Some((l1, l2)) = range.filter(|_| from_ex) {
                idx = Some(1);
                self.visual_for_range(l1, l2);
            }
        }
        let idx = idx.unwrap_or(0);
        match menu.strings[idx]
            .as_ref()
            .filter(|_| menu.modes & (1 << idx) != 0)
        {
            Some(keys) => {
                // A script runs the keys now; typed, they wait in the typeahead for the commands that follow.
                if self.current_sctx().0 != 0 || !from_ex {
                    self.run_mkeys(keys, menu.noremap[idx]);
                } else {
                    self.ins_typebuf(keys, menu.noremap[idx]);
                }
                Ok(())
            }
            None if from_ex => {
                let mode = [
                    "Normal",
                    "Visual",
                    "Select",
                    "Op-pending",
                    "Insert",
                    "Cmdline",
                    "Terminal",
                ]
                .get(idx)
                .copied()
                .unwrap_or("Normal");
                Err(format!("E335: Menu not defined for {mode} mode"))
            }
            None => Ok(()),
        }
    }

    /// The Visual area `:{range}emenu` makes: the one `gv` gives when it has the lines of the range, else the lines.
    fn visual_for_range(&mut self, l1: i64, l2: i64) {
        let last = self.buf.last_visual.map(|(_, a, b)| (a.line, b.line));
        let (a, b) = (
            l1.max(1) as usize - 1,
            (l2.max(1) as usize - 1).min(self.line_count() - 1),
        );
        if last.is_some_and(|(x, y)| (x.min(y), x.max(y)) == (a, b)) {
            self.run_keys_untyped(&crate::editor::parse::text_keys("gv"));
            return;
        }
        (self.win.line, self.win.col) = (a.min(self.line_count() - 1), 0);
        self.set_anchor((self.win.line, 0));
        self.mode = Mode::Visual(super::VKind::Line);
        // The column is `MAXCOL`, which `check_cursor` leaves past the end where Visual mode may be there.
        let len = self.line_chars(b);
        (self.win.line, self.win.col) = (
            b,
            if self.visual_past() {
                len
            } else {
                len.saturating_sub(1)
            },
        );
    }
}

/// The menus Neovim defines for the right button (`_defaults.lua`, "Default menus").
const DEFAULT_MENUS: &[(&str, &str)] = &[
    ("amenu", "PopUp.Open\\ in\\ web\\ browser  gx"),
    (
        "anoremenu",
        "PopUp.Inspect                 <Cmd>Inspect<CR>",
    ),
    (
        "anoremenu",
        "PopUp.Go\\ to\\ definition      <Cmd>lua vim.lsp.buf.definition()<CR>",
    ),
    (
        "anoremenu",
        "PopUp.Show\\ Diagnostics       <Cmd>lua vim.diagnostic.open_float()<CR>",
    ),
    (
        "anoremenu",
        "PopUp.Show\\ All\\ Diagnostics  <Cmd>lua vim.diagnostic.setqflist()<CR>",
    ),
    (
        "anoremenu",
        "PopUp.Configure\\ Diagnostics  <Cmd>help vim.diagnostic.config()<CR>",
    ),
    ("anoremenu", "PopUp.-1-                     <Nop>"),
    ("vnoremenu", "PopUp.Cut                     \"+x"),
    ("vnoremenu", "PopUp.Copy                    \"+y"),
    ("anoremenu", "PopUp.Paste                   \"+gP"),
    ("vnoremenu", "PopUp.Paste                   \"+P"),
    ("vnoremenu", "PopUp.Delete                  \"_x"),
    ("nnoremenu", "PopUp.Select\\ All             ggVG"),
    ("vnoremenu", "PopUp.Select\\ All             gg0oG$"),
    (
        "inoremenu",
        "PopUp.Select\\ All             <C-Home><C-O>VG",
    ),
    ("anoremenu", "PopUp.-2-                     <Nop>"),
    (
        "anoremenu",
        "PopUp.How-to\\ disable\\ mouse  <Cmd>help disable-mouse<CR>",
    ),
];

/// What the `MenuPopup` autocommand of `_defaults.lua` does when no language server, diagnostic or URL is there: it disables the items for them.
const POPUP_DISABLED: &[&str] = &[
    "PopUp.Go\\ to\\ definition",
    "PopUp.Open\\ in\\ web\\ browser",
    "PopUp.Show\\ Diagnostics",
    "PopUp.Show\\ All\\ Diagnostics",
    "PopUp.Configure\\ Diagnostics",
];

impl Editor {
    /// Defines the menus Neovim starts with.
    pub(super) fn install_default_menus(&mut self) {
        for &(cmd, arg) in DEFAULT_MENUS {
            let _ = self.ex_menu(cmd, false, 0, 0, arg);
        }
    }

    /// The `MenuPopup` autocommand of Neovim's defaults (group `nvim.popupmenu`), written in Rust.
    pub(super) fn menu_popup_event(&mut self) {
        for path in POPUP_DISABLED {
            let _ = self.ex_menu("amenu", false, 0, 0, &format!("disable {path}"));
        }
    }
}

impl Editor {
    /// The names `:menu`, `:emenu` and `:popup` complete (`set_context_in_menu_cmd`, `get_menu_name`, `get_menu_names`): the start of the
    /// word in `arg` and the names that follow the menu path before it. None when nothing can be completed there.
    pub(super) fn menu_complete(
        &self,
        cmd: &str,
        bang: bool,
        arg: &str,
        fuzzy: bool,
        ic: bool,
    ) -> Option<(usize, Vec<String>)> {
        let white = |c: char| c == ' ' || c == '\t';
        // Priorities, `enable` and `disable`.
        let numeric = arg
            .chars()
            .take_while(|c| c.is_ascii_digit() || *c == '.')
            .count();
        let mut p = numeric;
        if !arg[p..].starts_with(white) {
            p = ["enable", "disable"]
                .iter()
                .find(|w| {
                    arg.strip_prefix(**w)
                        .is_some_and(|r| r.is_empty() || r.starts_with(white))
                })
                .map_or(0, |w| w.len());
        }
        p += arg[p..].len() - arg[p..].trim_start_matches(white).len();
        let (start, mut after_dot) = (p, p);
        let mut it = arg[p..].char_indices().peekable();
        let mut end = arg.len();
        while let Some((i, c)) = it.next() {
            let at = p + i;
            if white(c) {
                end = at;
                break;
            }
            if c == '\\' || c == '\x16' {
                it.next();
            } else if c == '.' {
                after_dot = at + 1;
            }
        }
        // `:popup` only has menus, not items.
        let menus_only = cmd.starts_with("popup");
        if !menus_only && end < arg.len() {
            return None;
        }
        if end < arg.len() {
            return None;
        }
        let (modes, _, unmenu) = cmd_modes(cmd, bang);
        let modes = if unmenu { modes } else { ALL_MODES };
        // The menus the path before the word leads to.
        let mut list: &[Menu] = &self.menus.root;
        let mut name = arg[start..after_dot.saturating_sub(1).max(start)].to_string();
        if after_dot == start {
            name.clear();
        }
        while !name.is_empty() {
            let (part, rest) = name_skip(&name);
            let m = list.iter().find(|m| name_equal(&part, m))?;
            if (!rest.is_empty() && m.children.is_empty()) || m.modes & modes == 0 {
                return None;
            }
            list = &m.children;
            name = rest.to_string();
        }
        let emenu = cmd.starts_with('e');
        let escape = |s: &str| {
            s.chars()
                .flat_map(|c| {
                    if matches!(c, ' ' | '\t' | '\\' | '.') {
                        vec!['\\', c]
                    } else {
                        vec![c]
                    }
                })
                .collect::<String>()
        };
        let mut items = Vec::new();
        for m in list {
            let both = [Some(&m.dname), m.en_dname.as_ref()];
            if is_hidden(&m.dname)
                || (menus_only && (is_separator(&m.dname) || m.children.is_empty()))
            {
                continue;
            }
            if !menus_only && ((emenu && is_separator(&m.dname)) || m.dname.ends_with('.')) {
                continue;
            }
            if m.modes & modes == 0 {
                continue;
            }
            for d in both.into_iter().flatten() {
                if !d.is_empty() {
                    // A name with items is followed by the dot of the path.
                    let tail = if !menus_only && !m.children.is_empty() {
                        "."
                    } else {
                        ""
                    };
                    items.push((d.clone(), format!("{}{tail}", escape(d))));
                }
            }
        }
        let token: String = arg[after_dot..].chars().filter(|&c| c != '\\').collect();
        let low = |s: &str| if ic { s.to_lowercase() } else { s.to_string() };
        let items = if fuzzy && !token.is_empty() {
            items
                .into_iter()
                .filter(|(d, _)| low(d).contains(&low(&token)))
                .map(|(_, s)| s)
                .collect()
        } else {
            items
                .into_iter()
                .filter(|(d, _)| low(d).starts_with(&low(&token)))
                .map(|(_, s)| s)
                .collect()
        };
        Some((after_dot, items))
    }
}
