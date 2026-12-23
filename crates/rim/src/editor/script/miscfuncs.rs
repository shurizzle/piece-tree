//! Small builtins of many places: ports of `last_buffer_nr()` (`eval/deprecated.c`), `getwinpos()`, `getwinposx()`, `getwinposy()`
//! (`eval/window.c`), `foreground()`, `windowsversion()`, `gettext()`, `did_filetype()`, `swapname()`, `swapinfo()`
//! (`eval/funcs.c`, `memline.c`), `diff_filler()`, `diff_hlID()` (`diff.c`), `filecopy()` (`eval/fs.c`), `undofile()` (`undo.c`),
//! `getcellwidths()` and `setcellwidths()` (`mbyte.c`), `swapfilelist()` (`memline.c`).

use super::{
    Value,
    evalvars::full_name,
    filesearch::copy_option_part,
    funcs::{int, tv_get_lnum},
    value::DictMap,
};
use crate::editor::{Editor, graphemes};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// `last_buffer_nr()`: the highest buffer number.
pub(super) fn f_last_buffer_nr(e: &mut Editor, _: &[Value]) -> Value {
    int(e
        .all_buffers()
        .iter()
        .map(|b| b.id as i64)
        .max()
        .unwrap_or(0))
}

/// `getwinpos([{timeout}])`: the position of the window of the terminal, which a TUI does not know.
pub(super) fn f_getwinpos(_: &mut Editor, _: &[Value]) -> Value {
    Value::list(vec![int(-1), int(-1)])
}

/// `getwinposx()` and `getwinposy()`.
pub(super) fn f_getwinposxy(_: &mut Editor, _: &[Value]) -> Value {
    int(-1)
}

/// `foreground()`: nothing to do in a terminal.
pub(super) fn f_foreground(_: &mut Editor, _: &[Value]) -> Value {
    int(0)
}

/// `windowsversion()`: empty outside Windows.
pub(super) fn f_windowsversion(_: &mut Editor, _: &[Value]) -> Value {
    string("")
}

/// `gettext({text})`: the translation of the message, which is the text itself (rim has no translations).
pub(super) fn f_gettext(e: &mut Editor, a: &[Value]) -> Value {
    // `tv_check_for_nonempty_string_arg`: the type first.
    if !e.check_arg(matches!(a[0], Value::Str(_)), "E1174: String", 0)
        || !e.check_arg(
            matches!(&a[0], Value::Str(s) if !s.is_empty()),
            "E1175: Non-empty string",
            0,
        )
    {
        return int(0);
    }
    a[0].clone()
}

/// `did_filetype()`: a `FileType` autocommand set the filetype of the current buffer (`b_did_filetype`).
pub(super) fn f_did_filetype(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.buf.did_filetype))
}

/// `diff_filler({lnum})`: the filler lines above the line in diff mode.
pub(super) fn f_diff_filler(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    int(e.f_diff_filler(lnum))
}

/// `diff_hlID({lnum}, {col})`: the highlight of diff mode at a position.
pub(super) fn f_diff_hlid(e: &mut Editor, a: &[Value]) -> Value {
    let lnum = tv_get_lnum(e, &a[0]);
    // Ignore type error in {col}.
    let col = e.nr(&a[1]) as i32;
    int(e.f_diff_hlid(lnum, i64::from(col)))
}

/// `concat_fnames(a, b, true)`: a slash between them unless `a` is empty or ends in one.
fn concat_fnames(a: &str, b: &str) -> String {
    if a.is_empty() || a.ends_with('/') {
        format!("{a}{b}")
    } else {
        format!("{a}/{b}")
    }
}

/// `swapfilelist()`: `recover_names(NULL, false, list)`, the swap files of each directory of 'directory', as
/// `expand_wildcards` gives them.
pub(super) fn f_swapfilelist(e: &mut Editor, _: &[Value]) -> Value {
    use super::expand::{EW_FILE, EW_KEEPALL, EW_SILENT};
    let dirs = e.global_opts.directory.clone();
    let mut p = dirs.as_str();
    let mut out = Vec::new();
    while !p.is_empty() {
        let dir = copy_option_part(&mut p, ",");
        // Names that start with a dot are special on Unix: a pattern of their own.
        let names: Vec<String> = ["*.sw?", ".*.sw?", ".sw?"]
            .iter()
            .map(|n| {
                if dir == "." {
                    (*n).to_string()
                } else {
                    concat_fnames(&dir, n)
                }
            })
            .collect();
        let pats: Vec<&str> = names.iter().map(String::as_str).collect();
        for f in e
            .expand_wildcards(&pats, EW_KEEPALL | EW_FILE | EW_SILENT)
            .unwrap_or_default()
        {
            out.push(string(f));
        }
    }
    Value::list(out)
}

/// `swapname({buf})`: the swap file of the buffer.
pub(super) fn f_swapname(e: &mut Editor, a: &[Value]) -> Value {
    let Some(id) = e.tv_get_buf_emsg(&a[0]) else {
        return string("");
    };
    string(e.swap_name(id))
}

/// `swapinfo({fname})`: what block 0 of a swap file of Neovim (or Vim) says (`swapfile_dict`), or why it cannot be read.
pub(super) fn f_swapinfo(e: &mut Editor, a: &[Value]) -> Value {
    let fname = e.tv_str(&a[0]);
    Value::dict(swapfile_dict(&fname))
}

/// `format_swap` of `vim._core.swapfile`: a swap file as the rows `vim.ui.select()` shows for it (`:recover`).
pub(in crate::editor) fn format_swap(e: &mut Editor, path: &str) -> String {
    let d = swapfile_dict(path);
    let get = |k: &str| d.get(k).map(Value::text).unwrap_or_default();
    let base = std::path::Path::new(path)
        .file_name()
        .map_or(path.into(), |s| s.to_string_lossy().into_owned());
    let mtime = match d.get("mtime") {
        Some(t) => {
            let v = super::strfuncs::f_strftime(
                e,
                &[Value::Str("%a %b %d %H:%M:%S %Y".into()), t.clone()],
            );
            e.tv_str(&v)
        }
        None => "?".into(),
    };
    let mut lines = vec![base, format!("             dated: {mtime}")];
    if let Some(err) = d.get("error") {
        lines.push(format!("         [{}]", err.text()));
    } else {
        let fname = get("fname");
        lines.push(format!(
            "         file name: {}",
            if fname.is_empty() {
                "[No Name]"
            } else {
                &fname
            }
        ));
        lines.push(format!(
            "          modified: {}",
            if get("dirty") == "1" { "YES" } else { "no" }
        ));
        let (user, host) = (get("user"), get("host"));
        let parts: Vec<String> = [("user name", user), ("host name", host)]
            .into_iter()
            .filter(|(_, v)| !v.is_empty())
            .map(|(k, v)| format!("{k}: {v}"))
            .collect();
        if !parts.is_empty() {
            lines.push(format!("         {}", parts.join("   ")));
        }
        if let Some(Value::Int(pid)) = d
            .get("pid")
            .filter(|p| matches!(p, Value::Int(n) if *n > 0))
        {
            lines.push(format!("        process ID: {pid} (STILL RUNNING)"));
        }
    }
    lines.join("\n")
}

/// `swapfile_dict`: block 0 of the swap file `fname` (`ZeroBlock`).
fn swapfile_dict(fname: &str) -> DictMap {
    use std::io::Read;
    // `ZeroBlock`: id 2, version 10, page size 4, mtime 4, inode 4, pid 4, user 40, host 40, file name 900, then the magic numbers
    // of a long, an int, a short and a char, padded as the C struct is on a 64-bit machine.
    const NAME: usize = 2 + 10 + 4 * 4 + 40 + 40;
    const MAGIC: usize = NAME + 900;
    const SIZE: usize = MAGIC.next_multiple_of(8) + 16;
    let mut d = DictMap::new();
    let err = |d: &mut DictMap, m: &str| d.insert("error".into(), string(m));
    let Ok(mut f) = std::fs::File::open(fname) else {
        err(&mut d, "Cannot open file");
        return d;
    };
    let mut b = [0u8; SIZE];
    if f.read_exact(&mut b).is_err() {
        err(&mut d, "Cannot read file");
        return d;
    }
    // `ml_check_b0_id`, then `b0_magic_wrong` (the numbers in the byte order of this machine).
    if &b[..2] != b"b0" {
        err(&mut d, "Not a swap file");
        return d;
    }
    let long_at = MAGIC.next_multiple_of(8);
    let ok = b[long_at..long_at + 8] == 0x3031_3233i64.to_ne_bytes()
        && b[long_at + 8..long_at + 12] == 0x2021_2223i32.to_ne_bytes()
        && b[long_at + 12..long_at + 14] == 0x1213i16.to_ne_bytes() // `(int16_t)B0_MAGIC_SHORT`
        && b[long_at + 14] == 0x55;
    if !ok {
        err(&mut d, "Magic number mismatch");
        return d;
    }
    // `tv_dict_add_str_len`: the field up to its first NUL.
    let field = |r: std::ops::Range<usize>| {
        let s = &b[r];
        String::from_utf8_lossy(&s[..memchr::memchr(0, s).unwrap_or(s.len())]).into_owned()
    };
    let long = |at: usize| i64::from(u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]]));
    d.insert("version".into(), string(field(2..12)));
    d.insert("user".into(), string(field(28..68)));
    d.insert("host".into(), string(field(68..108)));
    d.insert("fname".into(), string(field(NAME..NAME + 900)));
    d.insert("pid".into(), int(swapfile_proc_running(long(24), fname)));
    d.insert("mtime".into(), int(long(16)));
    d.insert("dirty".into(), int(i64::from(b[MAGIC - 1] != 0)));
    d.insert("inode".into(), int(long(20)));
    d
}

/// `swapfile_proc_running`: the process that wrote the swap file when it still runs, else 0; a file older than the last boot
/// was written by none.
fn swapfile_proc_running(pid: i64, fname: &str) -> i64 {
    let booted = std::fs::read_to_string("/proc/uptime")
        .ok()
        .and_then(|u| u.split_whitespace().next()?.parse::<f64>().ok());
    let mtime = std::fs::metadata(fname)
        .ok()
        .and_then(|m| m.modified().ok())
        .and_then(|t| t.duration_since(std::time::UNIX_EPOCH).ok());
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs());
    if let (Some(up), Some(mt)) = (booted, mtime)
        && (mt.as_secs() as i64) < now as i64 - up as i64
    {
        return 0;
    }
    // `os_proc_running`: `kill(pid, 0)` without an error but `ESRCH`.
    let running = pid > 0
        && rustix::process::Pid::from_raw(pid as i32).is_some_and(|p| {
            !matches!(
                rustix::process::test_kill_process(p),
                Err(rustix::io::Errno::SRCH)
            )
        });
    if running { pid } else { 0 }
}

/// `filecopy({from}, {to})`: copies a file (a link as a link), not over an existing one; 1 when it did.
pub(super) fn f_filecopy(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure()
        || !e.check_arg(matches!(a[0], Value::Str(_)), "E1174: String", 0)
        || !e.check_arg(matches!(a[1], Value::Str(_)), "E1174: String", 1)
    {
        return int(0);
    }
    let (from, to) = (e.tv_str(&a[0]), e.tv_str(&a[1]));
    let Ok(m) = std::fs::symlink_metadata(&from) else {
        return int(0);
    };
    let ok = if m.file_type().is_symlink() {
        // `vim_copyfile`: a link is made again, pointing where it points.
        std::fs::read_link(&from)
            .is_ok_and(|t| !t.as_os_str().is_empty() && std::os::unix::fs::symlink(t, &to).is_ok())
    } else if m.is_file() {
        // `os_copy(.., UV_FS_COPYFILE_EXCL)`: never over an existing file; the mode bits come along.
        !std::path::Path::new(&to).exists() && std::fs::copy(&from, &to).is_ok()
    } else {
        false
    };
    int(i64::from(ok))
}

/// `undofile({name})`: the undo file Neovim would write for the file, in the first directory of 'undodir' that exists (the
/// last one is made when none does); empty for an empty name.
pub(super) fn f_undofile(e: &mut Editor, a: &[Value]) -> Value {
    let fname = e.tv_str(&a[0]);
    if fname.is_empty() {
        return string("");
    }
    let ffname = full_name(&fname, true);
    let name = undo_file_name(e, &ffname);
    string(name.unwrap_or_default())
}

/// `u_get_undo_file_name(ffname, false)`.
fn undo_file_name(e: &mut Editor, ffname: &str) -> Option<String> {
    // The file a link points to has the undo file.
    let ffname = resolve_symlink(e, ffname).unwrap_or_else(|| ffname.to_string());
    let udir = e.global_opts.undodir.clone();
    let mut dirp = udir.as_str();
    while !dirp.is_empty() {
        let dir = copy_option_part(&mut dirp, ",");
        if dir == "." {
            // "dir/name" -> "dir/.name.un~".
            let tail = super::evalvars::path_tail(&ffname);
            return Some(format!("{}.{}.un~", &ffname[..tail], &ffname[tail..]));
        }
        let mut dir = dir.as_str();
        while dir.len() > 1 && dir.ends_with('/') {
            dir = &dir[..dir.len() - 1];
        }
        let mut has_dir = std::path::Path::new(dir).is_dir();
        if !has_dir && dirp.is_empty() {
            // The last directory of the list is made.
            match std::fs::create_dir_all(dir) {
                Ok(()) => has_dir = true,
                Err(err) => {
                    let failed = first_missing(dir);
                    let msg = err.to_string();
                    let msg = msg.split(" (os error").next().unwrap_or(&msg).to_string();
                    e.error(format!(
                        "E5003: Unable to create directory \"{failed}\" for undo file: {}",
                        msg.to_lowercase()
                    ));
                }
            }
        }
        if has_dir {
            // `concat_fnames(dir_name, munged_name, true)`.
            let munged = ffname.replace('/', "%");
            let sep = if dir.ends_with('/') { "" } else { "/" };
            return Some(format!("{dir}{sep}{munged}"));
        }
    }
    None
}

/// The first directory of `dir` that does not exist (`os_mkdir_recurse`'s `failed_dir`).
fn first_missing(dir: &str) -> String {
    let p = std::path::Path::new(dir);
    p.ancestors()
        .filter(|a| !a.as_os_str().is_empty() && !a.exists())
        .last()
        .unwrap_or(p)
        .display()
        .to_string()
}

/// `resolve_symlink`: the file at the end of the links of `fname`, made absolute; none when `fname` is no link.
fn resolve_symlink(e: &mut Editor, fname: &str) -> Option<String> {
    let mut tmp = fname.to_string();
    for depth in 1.. {
        if depth == 100 {
            e.error(format!("E773: Symlink loop for \"{fname}\""));
            return None;
        }
        match std::fs::read_link(&tmp) {
            Ok(target) => {
                let target = target.to_string_lossy().into_owned();
                if target.starts_with('/') {
                    tmp = target;
                } else {
                    let tail = super::evalvars::path_tail(&tmp);
                    tmp = format!("{}{target}", &tmp[..tail]);
                }
            }
            // Not a link (`EINVAL`) or no such file: the name so far, the given one at the first step.
            Err(err)
                if matches!(err.raw_os_error(), Some(libc::EINVAL | libc::ENOENT)) && depth > 1 =>
            {
                break;
            }
            Err(_) => return None,
        }
    }
    Some(full_name(&tmp, true))
}

/// `getcellwidths()`: the table of `setcellwidths()`.
pub(super) fn f_getcellwidths(_: &mut Editor, _: &[Value]) -> Value {
    Value::list(
        graphemes::cell_widths()
            .into_iter()
            .map(|(a, b, w)| Value::list(vec![int(a.into()), int(b.into()), int(w.into())]))
            .collect(),
    )
}

/// `setcellwidths({list})`: the cells chars of 0x80 and above take, `[first, last, width]` for each range; an empty List clears
/// the table. A table that makes a char of 'fillchars' wide is refused.
pub(super) fn f_setcellwidths(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E714: List required");
        return int(0);
    };
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    let mut table: Vec<(i64, i64, i64)> = Vec::with_capacity(items.len());
    for (item, v) in items.iter().enumerate() {
        let Value::List(r) = v else {
            e.error(format!("E1109: List item {item} is not a List"));
            return int(0);
        };
        let nums: Vec<Value> = r.borrow().iter().cloned().collect();
        let mut got = Vec::new();
        for (i, n) in nums.iter().enumerate() {
            let Value::Int(n) = *n else { break };
            if i == 0 && n < 0x80 {
                e.error("E1114: Only values of 0x80 and higher supported");
                return int(0);
            }
            if i == 1 && n < got[0] {
                e.error(format!("E1111: List item {item} range invalid"));
                return int(0);
            }
            if i == 2 && !(1..=2).contains(&n) {
                e.error(format!("E1112: List item {item} cell width invalid"));
                return int(0);
            }
            got.push(n);
        }
        if got.len() != 3 {
            e.error(format!(
                "E1110: List item {item} does not contain 3 numbers"
            ));
            return int(0);
        }
        table.push((got[0], got[1], got[2]));
    }
    table.sort_by_key(|r| r.0);
    for i in 1..table.len() {
        if table[i].0 <= table[i - 1].1 {
            e.error(format!("E1113: Overlapping ranges for 0x{:x}", table[i].0));
            return int(0);
        }
    }
    let table = table
        .into_iter()
        .map(|(a, b, w)| {
            (
                a.clamp(0, u32::MAX.into()) as u32,
                b.clamp(0, u32::MAX.into()) as u32,
                w as u8,
            )
        })
        .collect();
    let old = graphemes::set_cell_widths(table);
    // `check_chars_options`: no char of 'fillchars' or 'listchars', global or of a window, may become wide.
    let lcs: Vec<String> = [
        e.global_opts.listchars.clone(),
        e.win.opts.listchars.clone(),
    ]
    .into_iter()
    .chain(e.windows.iter().map(|w| w.opts.listchars.clone()))
    .collect();
    let mut values = vec![
        e.global_opts.fillchars.clone(),
        e.win.opts.fillchars.clone(),
    ];
    values.extend(e.windows.iter().map(|w| w.opts.fillchars.clone()));
    if values
        .iter()
        .any(|v| crate::editor::options::check_fillchars(v).is_err())
    {
        graphemes::set_cell_widths(old);
        e.error("E835: Conflicts with value of 'fillchars'");
        return int(0);
    }
    if lcs
        .iter()
        .any(|v| crate::editor::options::parse_listchars(v).is_err())
    {
        graphemes::set_cell_widths(old);
        e.error("E834: Conflicts with value of 'listchars'");
        return int(0);
    }
    // `changed_window_setting_all`: every line is laid out again.
    e.cell_widths_changed();
    int(0)
}

impl Editor {
    /// The widths of chars changed: the rows each window keeps are laid out again (`changed_window_setting_all`).
    pub(super) fn cell_widths_changed(&mut self) {
        *self.win.layout.borrow_mut() = Default::default();
        for w in &self.windows {
            *w.layout.borrow_mut() = Default::default();
        }
        // `FOR_ALL_TAB_WINDOWS`.
        for i in 0..self.tabs.len() {
            for id in self.tab_win_list(i) {
                self.with_tab_window(i, id, Editor::changed_window_setting);
            }
        }
    }
}
