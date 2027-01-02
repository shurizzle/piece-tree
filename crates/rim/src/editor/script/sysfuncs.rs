//! History, environment and file system builtins of `cmdhist.c`, `eval/funcs.c` and `eval/fs.c`: `histadd()`,
//! `histdel()`, `histget()`, `histnr()`, `getenv()`, `setenv()`, `environ()`, `stdpath()`, `hostname()`, `tempname()`,
//! `executable()`, `exepath()`, the file information (`getfperm()`, `getftype()`...), `readdir()`, `rename()`,
//! `resolve()` and `chdir()`.

use std::{
    ffi::CString,
    os::unix::{
        ffi::OsStrExt,
        fs::{FileTypeExt, PermissionsExt},
    },
    path::Path,
};

use parking_lot::Mutex;
use piece_tree::{Regex, Text};

use super::{
    Value,
    funcs::{eval_expr_typval, int},
    value::{DictMap, RcStr},
};
use crate::editor::{Editor, cmdhist};

fn string(s: impl Into<RcStr>) -> Value {
    Value::Str(s.into())
}

// ---- history ---------------------------------------------------------------------------------------

/// `ccline.cmdfirstc` for `get_histtype`: the line being typed, else the last one.
fn hist_firstc(e: &Editor) -> Option<char> {
    e.cmdline_type().or(e.history.firstc)
}

/// `histadd({history}, {item})`.
pub(super) fn f_histadd(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return int(0);
    }
    let Some(name) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let Some(t) = cmdhist::get_histtype(&name, hist_firstc(e)) else {
        return int(0);
    };
    let item = e.tv_str(&a[1]);
    if item.is_empty() {
        return int(0);
    }
    e.history.init(e.buf.opts.history);
    e.history.add(t, &item, '\0', None);
    int(1)
}

/// `histdel({history} [, {item}])`: all of it, the entry with that index, or every entry the pattern matches.
pub(super) fn f_histdel(e: &mut Editor, a: &[Value]) -> Value {
    let Some(name) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let t = cmdhist::get_histtype(&name, hist_firstc(e));
    let done = match a.get(1) {
        None => t.is_some_and(|t| e.history.clear(t)),
        Some(Value::Int(n)) => t.is_some_and(|t| e.history.del_idx(t, i64::from(*n as i32))),
        Some(v) => {
            let pat = e.tv_str(v);
            match t {
                // `del_history_entry`: the case always matters.
                Some(t) if !pat.is_empty() && e.history.has_entries(t) => {
                    match Regex::new(&crate::editor::search::vim_classes(
                        &pat,
                        false,
                        false,
                        &e.buf.opts,
                    )) {
                        Ok(re) => e
                            .history
                            .del_matching(t, |s| Text::from(s).find_from(&re, 0).is_some()),
                        Err(_) => {
                            e.error(crate::editor::search::bad_pattern(&pat, &e.buf.opts));
                            false
                        }
                    }
                }
                _ => false,
            }
        }
    };
    int(i64::from(done))
}

/// `histget({history} [, {index}])`: the newest entry by default; empty for none.
pub(super) fn f_histget(e: &mut Editor, a: &[Value]) -> Value {
    let Some(name) = e.str_chk(&a[0]) else {
        return string("");
    };
    let Some(t) = cmdhist::get_histtype(&name, hist_firstc(e)) else {
        // `-1` is no history: `calc_hist_idx` finds nothing, also after reading the index.
        if let Some(v) = a.get(1) {
            e.nr_chk(v);
        }
        return string("");
    };
    let idx = match a.get(1) {
        None => e.history.newest(t),
        Some(v) => i64::from(e.nr_chk(v).unwrap_or(-1) as i32),
    };
    match e.history.calc_idx(t, idx) {
        Some(i) => string(e.history.list(t)[i].text.as_str()),
        None => string(""),
    }
}

/// `histnr({history})`: the number of the newest entry, -1 for none or an invalid history.
pub(super) fn f_histnr(e: &mut Editor, a: &[Value]) -> Value {
    let t = e
        .str_chk(&a[0])
        .and_then(|name| cmdhist::get_histtype(&name, hist_firstc(e)));
    int(t.map_or(-1, |t| e.history.newest(t)))
}

// ---- environment ---------------------------------------------------------------------------------------

/// `os_getenv`: None when not set, or set to nothing.
fn os_getenv(name: &str) -> Option<String> {
    if name.is_empty() {
        return None;
    }
    std::env::var_os(name)
        .filter(|v| !v.is_empty())
        .map(|v| v.to_string_lossy().into_owned())
}

/// `getenv({name})`: v:null when not set.
// shortcut: `$VIM` and `$VIMRUNTIME` are not made up when they are not set, when rim gets a runtime directory of its own
pub(super) fn f_getenv(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    os_getenv(&name).map_or(Value::None, string)
}

/// `setenv({name}, {val})`: v:null takes the variable away.
pub(super) fn f_setenv(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    if e.check_secure() {
        return int(0);
    }
    let val = if matches!(a[1], Value::None) {
        None
    } else {
        Some(e.tv_str(&a[1]))
    };
    // `os_setenv` fails without a message where the system refuses the name.
    let _ = super::set_env(&name, val.as_deref());
    int(0)
}

/// `environ()`.
pub(super) fn f_environ(_: &mut Editor, _: &[Value]) -> Value {
    let mut d = DictMap::new();
    for (k, v) in std::env::vars_os() {
        d.entry(RcStr::from_utf8_lossy(k.as_bytes()))
            .or_insert_with(|| Value::Str(RcStr::from_utf8_lossy(v.as_bytes())));
    }
    Value::dict(d)
}

/// `os_get_hostname`.
fn hostname() -> String {
    let mut buf = [0u8; 256];
    // SAFETY: the buffer is writable for its length; `gethostname` writes at most that many bytes.
    let r = unsafe { libc::gethostname(buf.as_mut_ptr().cast(), buf.len()) };
    if r != 0 {
        return String::new();
    }
    // A name that fills the buffer may come without its NUL.
    let end = buf.iter().position(|&b| b == 0).unwrap_or(buf.len());
    String::from_utf8_lossy(&buf[..end]).into_owned()
}

pub(super) fn f_hostname(_: &mut Editor, _: &[Value]) -> Value {
    string(hostname())
}

/// The name of rim's directories, where Neovim has `$NVIM_APPNAME` or `nvim`.
const APPNAME: &str = "rim";

/// `concat_fnames(dir, name, true)`.
fn concat_fnames(dir: &str, name: &str) -> String {
    if dir.is_empty() || dir.ends_with('/') {
        format!("{dir}{name}")
    } else {
        format!("{dir}/{name}")
    }
}

/// `stdpaths_get_xdg_var`: the variable, empty when set to nothing, else the default (the directory of `tempname()`,
/// without its slash, for `$XDG_RUNTIME_DIR`).
fn xdg_var(env: &str, default: Option<&str>) -> String {
    let v = match std::env::var_os(env) {
        Some(v) => v.to_string_lossy().into_owned(),
        None => match default {
            Some(d) => super::docmd::expand_env(d),
            None => {
                let d = vim_gettempdir().unwrap_or_else(|| "/tmp/".into());
                d[..d.len().saturating_sub(1)].to_string()
            }
        },
    };
    if !env.ends_with("_DIRS") {
        return v;
    }
    // `xdg_remove_duplicate`.
    let mut seen: Vec<&str> = Vec::new();
    for d in v.split(':') {
        if !seen.contains(&d) {
            seen.push(d);
        }
    }
    seen.join(":")
}

/// `stdpath('log')`.
pub(in crate::editor) fn stdpath_log() -> String {
    concat_fnames(
        &concat_fnames(&xdg_var("XDG_STATE_HOME", Some("~/.local/state")), APPNAME),
        "logs",
    )
}

/// `stdpath({what})`.
pub(super) fn f_stdpath(e: &mut Editor, a: &[Value]) -> Value {
    let Some(what) = e.str_chk(&a[0]) else {
        return string("");
    };
    let home = |env, default| concat_fnames(&xdg_var(env, Some(default)), APPNAME);
    let dirs = |env, default| {
        let v = xdg_var(env, Some(default));
        Value::list(
            v.split(':')
                .filter(|d| !d.is_empty())
                .map(|d| string(concat_fnames(d, APPNAME)))
                .collect(),
        )
    };
    match what.as_str() {
        "config" => string(home("XDG_CONFIG_HOME", "~/.config")),
        "data" => string(home("XDG_DATA_HOME", "~/.local/share")),
        "cache" => string(home("XDG_CACHE_HOME", "~/.cache")),
        "state" => string(home("XDG_STATE_HOME", "~/.local/state")),
        "log" => string(concat_fnames(
            &home("XDG_STATE_HOME", "~/.local/state"),
            "logs",
        )),
        "run" => string(xdg_var("XDG_RUNTIME_DIR", None)),
        "config_dirs" => dirs("XDG_CONFIG_DIRS", "/etc/xdg/"),
        "data_dirs" => dirs("XDG_DATA_DIRS", "/usr/local/share/:/usr/share/"),
        _ => {
            e.error(format!("E6100: \"{what}\" is not a valid stdpath"));
            string("")
        }
    }
}

// ---- temporary files ---------------------------------------------------------------------------------------

/// `vim_tempdir` (with its slash) and `temp_count`.
static TEMPDIR: Mutex<(Option<String>, u64)> = Mutex::new((None, 0));

/// `vim_mktempdir`: `<tmp>/rim.<user>/XXXXXX/`, the first `<tmp>` of `$TMPDIR`, `/tmp`, `.` and `~` that is a directory.
/// The `rim.<user>` level is skipped when it is not a directory of this user with mode 0700.
fn vim_mktempdir() -> Option<String> {
    use std::os::unix::fs::{DirBuilderExt, MetadataExt};
    // `os_get_username`: slashes would make more levels.
    let user = std::env::var("USER")
        .unwrap_or_default()
        .replace(['/', '\\'], "_");
    for dir in ["$TMPDIR", "/tmp", ".", "~"] {
        let tmp = super::docmd::expand_env(dir);
        if !Path::new(&tmp).is_dir() {
            continue;
        }
        let mut root = concat_fnames(&tmp, &format!("rim.{user}"));
        let _ = std::fs::DirBuilder::new().mode(0o700).create(&root);
        // SAFETY: `getuid` only reads the id of the process.
        let uid = unsafe { libc::getuid() };
        let valid = std::fs::metadata(&root)
            .is_ok_and(|m| m.is_dir() && m.uid() == uid && m.mode() & 0o777 == 0o700);
        if !valid {
            root.truncate(root.len() - user.len());
        }
        // `os_mkdtemp`: six random characters, tried until one is new.
        let seed = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map_or(0, |d| d.as_nanos() as u64);
        for i in 0..100u64 {
            let mut n = seed
                ^ (u64::from(std::process::id()) << 32)
                ^ i.wrapping_mul(0x9e37_79b9_7f4a_7c15);
            let name: String = (0..6)
                .map(|_| {
                    let c = b"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
                        [(n % 62) as usize];
                    n /= 62;
                    c as char
                })
                .collect();
            let path = if valid {
                concat_fnames(&root, &name)
            } else {
                format!("{root}{name}")
            };
            match std::fs::DirBuilder::new().mode(0o700).create(&path) {
                Ok(()) => return Some(format!("{path}/")),
                Err(err) if err.kind() == std::io::ErrorKind::AlreadyExists => continue,
                Err(_) => break,
            }
        }
    }
    None
}

/// `vim_gettempdir`: made again when it went away.
pub(in crate::editor) fn vim_gettempdir() -> Option<String> {
    let mut t = TEMPDIR.lock();
    if t.0.as_ref().is_none_or(|d| !Path::new(d).is_dir()) {
        t.0 = vim_mktempdir();
    }
    t.0.clone()
}

/// `vim_deltempdir`: at exit, the directory of `tempname()` goes with what is in it.
pub fn delete_tempdir() {
    if let Some(d) = TEMPDIR.lock().0.take() {
        let _ = std::fs::remove_dir_all(d);
    }
}

/// `tempname()`.
pub(super) fn f_tempname(_: &mut Editor, _: &[Value]) -> Value {
    string(vim_tempname().unwrap_or_default())
}

/// `vim_tempname`: a name in rim's own directory, a new number each time; none without the directory.
pub(in crate::editor) fn vim_tempname() -> Option<String> {
    let dir = vim_gettempdir()?;
    let mut t = TEMPDIR.lock();
    let n = t.1;
    t.1 += 1;
    Some(format!("{dir}{n}"))
}

// ---- files ---------------------------------------------------------------------------------------

/// `uv_fs_access`.
fn access(name: &str, mode: libc::c_int) -> bool {
    let Ok(c) = CString::new(name) else {
        return false;
    };
    // SAFETY: `c` is a NUL-terminated string that lives across the call; `access` only reads it.
    unsafe { libc::access(c.as_ptr(), mode) == 0 }
}

/// `readfile`'s `file_readonly`: the file has no write bit or this process may not write it (`os_file_is_writable`).
pub(in crate::editor) fn file_readonly(name: &std::path::Path) -> bool {
    use std::os::unix::fs::PermissionsExt;
    let no_w_bit = std::fs::metadata(name).is_ok_and(|m| m.permissions().mode() & 0o222 == 0);
    no_w_bit || !access(&name.to_string_lossy(), libc::W_OK)
}

/// `is_executable`: a regular file (after links) this process may run; its absolute name when asked.
fn is_executable(name: &str) -> bool {
    std::fs::metadata(name).is_ok_and(|m| m.is_file()) && access(name, libc::X_OK)
}

/// `os_can_exe(name, &abspath, true)`: a name with a `/` is taken as it is, any other is looked for in `$PATH`.
pub(in crate::editor) fn os_can_exe(name: &str) -> Option<String> {
    if name.contains('/') {
        return is_executable(name).then(|| save_abs_path(name));
    }
    let path = os_getenv("PATH")?;
    path.split(':')
        .map(|dir| concat_fnames(dir, name))
        .find(|f| is_executable(f))
        .map(|f| save_abs_path(&f))
}

/// `save_abs_path`: a relative name as an absolute one.
fn save_abs_path(name: &str) -> String {
    if name.starts_with('/') {
        name.to_string()
    } else {
        super::evalvars::full_name(name, true)
    }
}

/// `executable({expr})`.
pub(super) fn f_executable(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_arg(matches!(a[0], Value::Str(_)), "E1174: String", 0) {
        return int(0);
    }
    let name = e.tv_str(&a[0]);
    int(i64::from(os_can_exe(&name).is_some()))
}

/// `exepath({expr})`.
pub(super) fn f_exepath(e: &mut Editor, a: &[Value]) -> Value {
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
    let name = e.tv_str(&a[0]);
    string(os_can_exe(&name).unwrap_or_default())
}

/// `getfperm({fname})`: `rwxr-x---`, empty when there is no such file.
pub(super) fn f_getfperm(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    let Ok(m) = std::fs::metadata(&name) else {
        return string("");
    };
    let mode = m.permissions().mode();
    string(
        (0..9)
            .map(|i| {
                if mode & (1 << (8 - i)) != 0 {
                    b"rwx"[i % 3] as char
                } else {
                    '-'
                }
            })
            .collect::<String>(),
    )
}

/// `setfperm({fname}, {mode})`: any character other than `-` sets the bit.
pub(super) fn f_setfperm(e: &mut Editor, a: &[Value]) -> Value {
    let Some(name) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let Some(mode_str) = e.str_chk(&a[1]) else {
        return int(0);
    };
    if mode_str.len() != 9 {
        e.error(format!("E475: Invalid argument: {mode_str}"));
        return int(0);
    }
    let mode = mode_str
        .bytes()
        .fold(0, |m, c| m << 1 | u32::from(c != b'-'));
    int(i64::from(
        std::fs::set_permissions(&name, std::fs::Permissions::from_mode(mode)).is_ok(),
    ))
}

/// `getftime({fname})`: the time of the last change in seconds, -1 when there is no such file.
pub(super) fn f_getftime(e: &mut Editor, a: &[Value]) -> Value {
    use std::os::unix::fs::MetadataExt;
    let name = e.tv_str(&a[0]);
    int(std::fs::metadata(&name).map_or(-1, |m| m.mtime()))
}

/// `getftype({fname})`: the kind of the file itself (a link is not followed).
pub(super) fn f_getftype(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    let Ok(m) = std::fs::symlink_metadata(&name) else {
        return string("");
    };
    let t = m.file_type();
    string(if t.is_file() {
        "file"
    } else if t.is_dir() {
        "dir"
    } else if t.is_symlink() {
        "link"
    } else if t.is_block_device() {
        "bdev"
    } else if t.is_char_device() {
        "cdev"
    } else if t.is_fifo() {
        "fifo"
    } else if t.is_socket() {
        "socket"
    } else {
        "other"
    })
}

/// `filewritable({file})`: 1 for a file, 2 for a directory this process may write.
pub(super) fn f_filewritable(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    if !access(&name, libc::W_OK) {
        return int(0);
    }
    int(if Path::new(&name).is_dir() { 2 } else { 1 })
}

/// `readdir({directory} [, {expr}])` (`readdir_core`, `readdir_checkitem`): the names but `.` and `..`, sorted; `{expr}`
/// keeps a name when it gives non-zero, stops the listing when it gives less than zero.
pub(super) fn f_readdir(e: &mut Editor, a: &[Value]) -> Value {
    let path = e.tv_str(&a[0]);
    let Ok(dir) = std::fs::read_dir(&path) else {
        // `smsg`: a message, not an error.
        e.info(format!("E484: Can't open file {path}"));
        return Value::list(Vec::new());
    };
    let mut names = Vec::new();
    for entry in dir.flatten() {
        let name = String::from_utf8_lossy(entry.file_name().as_bytes()).into_owned();
        if let Some(expr) = a.get(1) {
            let r = readdir_checkitem(e, expr, &name);
            if r < 0 {
                break;
            }
            if r == 0 {
                continue;
            }
        }
        names.push(name);
    }
    names.sort_unstable();
    Value::list(names.into_iter().map(string).collect())
}

/// `readdir_checkitem`: `{expr}` with `v:val` set to the name (a Funcref gets it as its argument), -1 after an error.
fn readdir_checkitem(e: &mut Editor, expr: &Value, name: &str) -> i64 {
    let save = e.vim_vars.borrow_mut().insert("val".into(), string(name));
    let r = if matches!(expr, Value::Func(_) | Value::Partial(_)) {
        match e.call_value(expr, vec![string(name)], None) {
            Ok(v) => Some(v),
            Err(m) => {
                e.error(m);
                None
            }
        }
    } else {
        eval_expr_typval(e, expr)
    };
    let n = r.map_or(0, |v| e.nr_chk(&v).unwrap_or(-1));
    match save {
        Some(v) => e.vim_vars.borrow_mut().insert("val".into(), v),
        None => e.vim_vars.borrow_mut().remove("val"),
    };
    n
}

/// `rename({from}, {to})` (`vim_rename`): 0 when done; a rename across file systems copies.
pub(super) fn f_rename(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return int(-1);
    }
    let (from, to) = (e.tv_str(&a[0]), e.tv_str(&a[1]));
    int(vim_rename(&from, &to))
}

/// `vim_rename`: 0 when done, -1 on failure; `to` is never removed while `from` is missing.
fn vim_rename(from: &str, to: &str) -> i64 {
    use std::os::unix::fs::MetadataExt;
    // The same name: nothing to do, unless only the case of the tail differs with 'fileignorecase'.
    let mut use_tmp_file = false;
    if super::expand::fname_eq(from, to) {
        if super::expand::fic() && from[tail(from)..] != to[tail(to)..] {
            use_tmp_file = true;
        } else {
            return 0;
        }
    }
    let Ok(from_info) = std::fs::metadata(from) else {
        return -1;
    };
    // Names that differ in case on a file system that ignores it are the same file.
    if std::fs::metadata(to).is_ok_and(|t| (t.dev(), t.ino()) == (from_info.dev(), from_info.ino()))
    {
        use_tmp_file = true;
    }
    if use_tmp_file {
        return rename_with_tmp(from, to);
    }
    if std::fs::rename(from, to).is_ok() {
        return 0;
    }
    // Retry after removing "to", e.g. when renaming a directory over a file.
    if std::fs::remove_file(to).is_ok() && std::fs::rename(from, to).is_ok() {
        return 0;
    }
    if std::fs::copy(from, to).is_err() {
        return -1;
    }
    let _ = std::fs::remove_file(from);
    0
}

/// `rename_with_tmp`: `from` to a free name of its directory, then to `to`.
fn rename_with_tmp(from: &str, to: &str) -> i64 {
    let dir = &from[..tail(from)];
    for n in 123..99999 {
        let tmp = format!("{dir}{n}");
        if std::fs::symlink_metadata(&tmp).is_ok() {
            continue;
        }
        if std::fs::rename(from, &tmp).is_err() {
            return -1;
        }
        if std::fs::rename(&tmp, to).is_ok() {
            return 0;
        }
        let _ = std::fs::rename(&tmp, from);
        return -1;
    }
    -1
}

/// `path_next_component`: the byte after the first `/` from `i`, or the end.
fn next_component(s: &str, i: usize) -> usize {
    s[i..].find('/').map_or(s.len(), |j| i + j + 1)
}

/// `path_tail`: the byte after the last `/`.
fn tail(s: &str) -> usize {
    s.rfind('/').map_or(0, |i| i + 1)
}

/// `resolve({filename})`: every symbolic link of the name followed, one component at a time; a relative name stays
/// relative. None after `E655`.
fn resolve(fname: &str) -> Option<String> {
    let mut p = fname.to_string();
    let b = p.as_bytes();
    let relative_to_current = b.first() == Some(&b'.')
        && (b.get(1) == Some(&b'/') || (b.get(1) == Some(&b'.') && b.get(2) == Some(&b'/')));
    let has_trailing_sep = p.len() > 1 && p.ends_with('/');
    if has_trailing_sep {
        // The slash breaks `readlink`.
        p.pop();
    }
    let q = next_component(&p, 0);
    let mut remain = None;
    if q < p.len() {
        remain = Some(p[q - 1..].to_string());
        p.truncate(q - 1);
    }
    let mut limit = 100;
    loop {
        while let Ok(target) = std::fs::read_link(&p) {
            let mut buf = String::from_utf8_lossy(target.as_os_str().as_bytes()).into_owned();
            if buf.is_empty() {
                break;
            }
            if limit == 0 {
                return None;
            }
            limit -= 1;
            if remain.is_none() && has_trailing_sep && !buf.ends_with('/') {
                buf.push('/');
            }
            let q = next_component(&buf, usize::from(buf.starts_with('/')));
            if q < buf.len() {
                remain = Some(match remain {
                    Some(r) => format!("{}{r}", &buf[q - 1..]),
                    None => buf[q - 1..].to_string(),
                });
                buf.truncate(q - 1);
            }
            let mut t = tail(&p);
            if t > 0 && t == p.len() {
                p.pop();
                t = tail(&p);
            }
            if t > 0 && !buf.starts_with('/') {
                p.truncate(t);
                p.push_str(&buf);
            } else {
                p = buf;
            }
        }
        let Some(r) = remain.take() else { break };
        // The next component of what is left joins the name.
        let q = next_component(&r, 1);
        let len = q - usize::from(q < r.len());
        p.push_str(&r[..len]);
        if q < r.len() {
            remain = Some(r[q - 1..].to_string());
        }
    }
    if !p.starts_with('/') {
        let b = p.as_bytes();
        let is_dot = b.first() == Some(&b'.')
            && (b.len() == 1 || b[1] == b'/' || (b[1] == b'.' && (b.len() == 2 || b[2] == b'/')));
        if relative_to_current && !p.is_empty() && !is_dot {
            p.insert_str(0, "./");
        } else if !relative_to_current {
            // A `./` the links made at the start goes; only the first one, as `STRMOVE(p, p + 2)` does.
            let mut q = 0;
            while p[q..].starts_with("./") {
                q += 2;
            }
            if q > 0 {
                p.drain(..2);
            }
        }
    }
    if !has_trailing_sep && p.ends_with('/') {
        // `path_tail_with_sep`: the slashes at the end go, but not the one of the root.
        let keep = p
            .trim_end_matches('/')
            .len()
            .max(usize::from(p.starts_with('/')));
        p.truncate(keep);
    }
    Some(p)
}

pub(super) fn f_resolve(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    let Some(p) = resolve(&name) else {
        e.error("E655: Too many symbolic links (cycle?)");
        return string("");
    };
    let mut b = p.into_bytes();
    super::strfuncs::simplify_filename(&mut b);
    string(RcStr::from_utf8_lossy(&b))
}

/// `chdir({dir} [, {scope}])`: the directory before, empty when it did not change.
pub(super) fn f_chdir(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return string("");
    }
    let Value::Str(dir) = &a[0] else {
        return string("");
    };
    let dir = dir.to_string();
    let cwd = crate::editor::buffers::cwd().unwrap_or_default();
    let scope = match a.get(1) {
        Some(v) => {
            let s = e.tv_str(v);
            if !matches!(s.as_str(), "global" | "tabpage" | "window" | "buffer") {
                // The directory before is already the value.
                e.error(format!("E475: Invalid value for argument scope: {s}"));
                return string(cwd);
            }
            s
        }
        None if e.buf.localdir.is_some() => "buffer".to_string(),
        None if e.win.localdir.is_some() => "window".to_string(),
        None if e.tp_localdir.is_some() => "tabpage".to_string(),
        None => "global".to_string(),
    };
    string(if e.do_chdir(&dir, &scope) {
        cwd
    } else {
        String::new()
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "calls foreign C code: gethostname, getuid and access of libc"
    )]
    #[test]
    fn libc_calls_answer() {
        assert!(!hostname().is_empty());
        assert!(
            access("/", libc::R_OK)
                && !access("/no/such/file", libc::F_OK)
                && !access("a\0b", libc::F_OK)
        );
        let d = vim_gettempdir().expect("a temporary directory");
        assert!(d.ends_with('/') && Path::new(&d).is_dir());
        delete_tempdir();
        assert!(!Path::new(&d).exists());
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn resolve_follows_links_one_component_at_a_time() {
        // Canonical: on macOS the temporary directory is under `/var`, a link to `/private/var`, which `resolve` follows.
        let dir = std::env::temp_dir()
            .canonicalize()
            .unwrap()
            .join(format!("rim-resolve-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(dir.join("real/sub")).unwrap();
        std::os::unix::fs::symlink("real", dir.join("l1")).unwrap();
        std::os::unix::fs::symlink("l1/sub", dir.join("l2")).unwrap();
        std::os::unix::fs::symlink("loop", dir.join("loop")).unwrap();
        let d = dir.to_str().unwrap();
        assert_eq!(
            resolve(&format!("{d}/l2/x")).unwrap(),
            format!("{d}/real/sub/x")
        );
        assert_eq!(resolve(&format!("{d}/l1/")).unwrap(), format!("{d}/real/"));
        assert_eq!(resolve(&format!("{d}/loop")), None);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
