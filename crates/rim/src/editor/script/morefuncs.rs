//! More builtin functions of `eval/funcs.c`, `eval/fs.c` and `eval.c`: bit operations, `sha256()`, `getfsize()`, `str2list()`,
//! `list2str()`, `slice()` and `readfile()`.

use sha2::{Digest, Sha256};

use super::{Value, funcs::int};
use crate::editor::{Editor, graphemes};

/// `and()`, `or()`, `xor()`: both arguments are `tv_get_number_chk(.., NULL)`, -1 after an error.
pub(super) fn f_bitop(e: &mut Editor, a: &[Value], op: fn(i64, i64) -> i64) -> Value {
    let x = e.nr_chk(&a[0]).unwrap_or(-1);
    let y = e.nr_chk(&a[1]).unwrap_or(-1);
    int(op(x, y))
}

pub(super) fn f_invert(e: &mut Editor, a: &[Value]) -> Value {
    int(!e.nr_chk(&a[0]).unwrap_or(-1))
}

/// `sha256({string} | {blob})`.
pub(super) fn f_sha256(e: &mut Editor, a: &[Value]) -> Value {
    let hash = match &a[0] {
        Value::Blob(b) => Sha256::digest(&b.borrow().bytes),
        v => Sha256::digest(e.tv_str(v).as_bytes()),
    };
    Value::Str(
        hash.iter()
            .map(|b| format!("{b:02x}"))
            .collect::<String>()
            .into(),
    )
}

/// `getfsize({fname})`: the size, 0 for a directory, -1 for none.
pub(super) fn f_getfsize(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    match std::fs::metadata(&name) {
        Ok(m) if m.is_dir() => int(0),
        Ok(m) => int(i64::try_from(m.len()).unwrap_or(-2)),
        Err(_) => int(-1),
    }
}

/// `str2list({string})`: the code points.
pub(super) fn f_str2list(e: &mut Editor, a: &[Value]) -> Value {
    Value::list(
        e.tv_str(&a[0])
            .chars()
            .map(|c| int(i64::from(u32::from(c))))
            .collect(),
    )
}

/// `list2str({list})`.
// shortcut: a number that is no Unicode scalar value (Neovim writes its bytes anyway) gives U+FFFD, strings being valid UTF-8; when they may hold any bytes
pub(super) fn f_list2str(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E474: Invalid argument");
        return Value::Str(String::new().into());
    };
    let items = l.borrow().to_vec();
    let mut out = String::new();
    for x in &items {
        let n = e.nr(x);
        // A NUL ends the string.
        if n as i32 == 0 {
            break;
        }
        out.push(
            u32::try_from(n as i32)
                .ok()
                .and_then(char::from_u32)
                .unwrap_or('\u{fffd}'),
        );
    }
    Value::Str(out.into())
}

/// `slice({expr}, {start} [, {end}])` (`f_slice`, `eval_index_inner` with `exclusive`): like `expr[start:end - 1]`, a String by characters.
pub(super) fn f_slice(e: &mut Editor, a: &[Value]) -> Value {
    // `check_can_index`: a Funcref, a Float and a special value are not sliced.
    if matches!(
        a[0],
        Value::Func(_) | Value::Partial(_) | Value::Float(_) | Value::Bool(_) | Value::None
    ) {
        return int(0);
    }
    let is_dict = matches!(a[0], Value::Dict(_));
    let mut n1 = if is_dict { 0 } else { e.nr(&a[1]) };
    // A Dictionary is no range: `eval_index_inner` fails without a message and the value stays.
    if is_dict {
        return a[0].clone();
    }
    let mut n2 = match a.get(2) {
        Some(v) => e.nr(v),
        None => i64::MAX,
    };
    match &a[0] {
        Value::Int(_) | Value::Str(_) => {
            let s = e.tv_str(&a[0]);
            Value::Str(string_slice(&s, n1, n2).into())
        }
        Value::Blob(b) => {
            let bytes = b.borrow().bytes.clone();
            let len = bytes.len() as i64;
            if n1 < 0 {
                n1 = (len + n1).max(0);
            }
            if n2 < 0 {
                n2 += len;
            } else if n2 >= len {
                n2 = len;
            }
            n2 -= 1;
            if n1 >= len || n2 < 0 || n1 > n2 {
                Value::null_blob()
            } else {
                Value::blob(bytes[n1 as usize..=n2 as usize].to_vec())
            }
        }
        Value::List(l) => {
            let items = l.borrow().to_vec();
            let len = items.len() as i64;
            if n1 < 0 {
                n1 += len;
            }
            if n1 < 0 || n1 >= len {
                n1 = len;
            }
            if n2 < 0 {
                n2 += len;
            } else if n2 >= len {
                n2 = len;
            }
            n2 -= 1;
            if n2 < 0 || n2 + 1 < n1 {
                n2 = -1;
            }
            Value::list(if n2 < n1 {
                Vec::new()
            } else {
                items[n1 as usize..=n2 as usize].to_vec()
            })
        }
        _ => a[0].clone(),
    }
}

/// `string_slice(str, first, last, exclusive = true)`: characters `first` to before `last`; none is "".
fn string_slice(s: &str, first: i64, last: i64) -> String {
    let chars: Vec<&str> = graphemes_or_chars(s);
    let len = chars.len() as i64;
    // `char_idx2byte`: negative counts from the end, past the end is the end, before the start is none.
    let idx = |i: i64| -> Option<i64> {
        if i < 0 {
            (len + i >= 0).then_some(len + i)
        } else {
            Some(i.min(len))
        }
    };
    let start = idx(first).unwrap_or(0);
    let end = if last == i64::MAX {
        len
    } else {
        idx(last).unwrap_or(-1)
    };
    if start >= len || end <= start {
        return String::new();
    }
    chars[start as usize..end as usize].concat()
}

/// The characters of a String with their composing characters: what `utfc_ptr2len` steps over.
fn graphemes_or_chars(s: &str) -> Vec<&str> {
    graphemes::iter(s).collect()
}

/// `readfile({fname} [, {type} [, {max}]])` (`read_file_or_blob`): `b` keeps CR and gives an empty last line, `B` gives a Blob.
pub(super) fn f_readfile(e: &mut Editor, a: &[Value]) -> Value {
    let (mut binary, mut as_blob, mut maxline) = (false, false, i64::MAX);
    if let Some(t) = a.get(1) {
        // The type is read once for `b` and once more for `B`: a bad one gives its message twice.
        binary = e.tv_str(t) == "b";
        as_blob = !binary && e.tv_str(t) == "B";
        if let Some(m) = a.get(2) {
            maxline = e.nr(m);
        }
    }
    let fname = e.tv_str(&a[0]);
    let none = || {
        if as_blob {
            Value::blob(Vec::new())
        } else {
            Value::list(Vec::new())
        }
    };
    if std::path::Path::new(&fname).is_dir() {
        e.error(format!("E17: \"{fname}\" is a directory"));
        return none();
    }
    let data = if fname.is_empty() {
        None
    } else {
        std::fs::read(&fname).ok()
    };
    let Some(mut data) = data else {
        e.error(format!(
            "E484: Can't open file {}",
            if fname.is_empty() { "<empty>" } else { &fname }
        ));
        return none();
    };
    if as_blob {
        return Value::blob(data);
    }
    // A UTF-8 byte order mark is dropped, but for the `b` type.
    if !binary {
        let mut kept = Vec::with_capacity(data.len());
        let mut i = 0;
        while i < data.len() {
            if data[i..].starts_with(&[0xef, 0xbb, 0xbf]) {
                i += 3;
            } else {
                kept.push(data[i]);
                i += 1;
            }
        }
        data = kept;
    }
    let mut lines: Vec<Vec<u8>> = Vec::new();
    // A NUL stays in its line as a NL, which is how Vimscript holds one.
    // shortcut: bytes that are not UTF-8 become U+FFFD (Neovim keeps them), strings being valid UTF-8; when they may hold any bytes
    let text = |b: &[u8]| {
        Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(
            &b.iter()
                .map(|&c| if c == 0 { b'\n' } else { c })
                .collect::<Vec<u8>>(),
        ))
    };
    let mut start = 0;
    let mut done = maxline == 0;
    let push = |lines: &mut Vec<Vec<u8>>, line: Vec<u8>, done: &mut bool| {
        lines.push(line);
        if maxline < 0 {
            if lines.len() as i64 > -maxline {
                lines.remove(0);
            }
        } else if lines.len() as i64 >= maxline {
            *done = true;
        }
    };
    let mut p = 0;
    while !done && p < data.len() {
        if data[p] == b'\n' {
            let mut line = data[start..p].to_vec();
            // Remove CRs before the line break.
            while !binary && line.last() == Some(&b'\r') {
                line.pop();
            }
            push(&mut lines, line, &mut done);
            start = p + 1;
        }
        p += 1;
    }
    // The last line has no line break: it stays as it is (no CR removed), and there is an empty one after a break in binary mode.
    if !done && (start < data.len() || binary) {
        push(&mut lines, data[start..].to_vec(), &mut done);
    }
    Value::list(lines.iter().map(|l| text(l)).collect())
}

/// `save_tv_as_string(.., endnl = false, crlf = false)`: what `system()` gives the command as input. `None` is no input and `Err` an error
/// that was given.
fn input_text(e: &mut Editor, v: &Value) -> Result<Option<Vec<u8>>, ()> {
    match v {
        // A buffer: its lines, each with a line break (a NL in one is a NUL).
        Value::Int(n) => {
            let Some(b) = usize::try_from(*n).ok().and_then(|id| e.buffer(id)) else {
                e.error(format!("E86: Buffer {n} does not exist"));
                return Err(());
            };
            let text = b.doc.text();
            let mut out = Vec::new();
            for i in 0..text.line_count() {
                out.extend(
                    text.line(i)
                        .to_string()
                        .bytes()
                        .map(|c| if c == b'\n' { 0 } else { c }),
                );
                out.push(b'\n');
            }
            Ok((!out.is_empty()).then_some(out))
        }
        Value::List(l) => {
            let items = l.borrow().to_vec();
            let mut out = Vec::new();
            for (i, x) in items.iter().enumerate() {
                out.extend(e.tv_str(x).bytes().map(|c| if c == b'\n' { 0 } else { c }));
                if i + 1 < items.len() {
                    out.push(b'\n');
                }
            }
            Ok((!out.is_empty()).then_some(out))
        }
        v => match e.str_chk(v) {
            Some(s) => Ok((!s.is_empty()).then(|| s.into_bytes())),
            None => Err(()),
        },
    }
}

/// `os_can_exe`: `name` is a file that can be run, or is found in `$PATH`.
pub(super) fn find_exe(name: &str) -> Option<std::path::PathBuf> {
    use std::os::unix::fs::PermissionsExt;
    let ok = |p: &std::path::Path| {
        p.metadata()
            .is_ok_and(|m| m.is_file() && m.permissions().mode() & 0o111 != 0)
    };
    if name.contains('/') {
        return ok(std::path::Path::new(name)).then(|| name.into());
    }
    std::env::split_paths(&std::env::var_os("PATH")?)
        .map(|d| d.join(name))
        .find(|p| ok(p))
}

/// `system({cmd} [, {input}])` and `systemlist({cmd} [, {input} [, {keepempty}]])` (`get_system_output_as_rettv`): the output of the
/// command with what it wrote to its standard error, and `v:shell_error` set.
pub(super) fn f_system(e: &mut Editor, a: &[Value], list: bool) -> Value {
    // An error before the command runs leaves the empty String (`systemlist()` too); no output is an empty List for it.
    let none = || Value::Str(String::new().into());
    let input = match a.get(1) {
        None => None,
        Some(v) => match input_text(e, v) {
            Ok(i) => i,
            Err(()) => return none(),
        },
    };
    // The command: a String goes to the shell, a List is the program and its arguments.
    let argv: Vec<String> = match &a[0] {
        Value::List(l) => {
            let items = l.borrow().to_vec();
            if items.is_empty() {
                e.error("E474: Invalid argument");
                return none();
            }
            let Some(prog) = e.str_chk(&items[0]) else {
                return none();
            };
            let Some(exe) = find_exe(&prog) else {
                e.error(format!(
                    "E475: Invalid value for argument cmd: '{prog}' is not executable"
                ));
                e.vim_vars
                    .borrow_mut()
                    .insert("shell_error".into(), super::funcs::int(-1));
                return none();
            };
            let mut v = vec![exe.to_string_lossy().into_owned()];
            for x in &items[1..] {
                let Some(s) = e.str_chk(x) else { return none() };
                v.push(s);
            }
            v
        }
        Value::Str(_) => {
            // "shell semantics": 'shell' and 'shellcmdflag' with the command.
            let cmd = e.tv_str(&a[0]);
            let mut v: Vec<String> = e
                .buf
                .opts
                .shell
                .split_whitespace()
                .map(str::to_string)
                .collect();
            if v.is_empty() {
                v.push("sh".into());
            }
            v.push("-c".into());
            v.push(cmd);
            v
        }
        _ => {
            e.error("E475: Invalid argument: expected String or List");
            return none();
        }
    };
    // `p_verbose > 3`: the command (`shell_argv_to_str`: each word in quotes, at most 255 bytes).
    if e.buf.opts.verbose > 3 {
        let mut joined = argv
            .iter()
            .map(|w| format!("'{w}'"))
            .collect::<Vec<_>>()
            .join(" ");
        if joined.len() > 255 {
            let mut cut = 252;
            while !joined.is_char_boundary(cut) {
                cut -= 1;
            }
            joined.truncate(cut);
            joined.push_str("...");
        }
        e.verbose_msg(format!("Executing command: \"{joined}\"\n\n"));
    }
    let (status, out) = run_command(&argv, input);
    e.vim_vars
        .borrow_mut()
        .insert("shell_error".into(), super::funcs::int(status));
    let Some(out) = out.filter(|o| !o.is_empty()) else {
        return if list {
            Value::list(Vec::new())
        } else {
            none()
        };
    };
    if list {
        let keepempty = a.len() > 2 && e.nr(&a[2]) != 0;
        let mut data = out.as_slice();
        if !keepempty && data.last() == Some(&b'\n') {
            data = &data[..data.len() - 1];
        }
        // `encode_list_write`: the lines, a NUL in one is a NL, and an empty one after a final line break.
        let line = |b: &[u8]| {
            Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(
                &b.iter()
                    .map(|&c| if c == 0 { b'\n' } else { c })
                    .collect::<Vec<u8>>(),
            ))
        };
        let mut items: Vec<Value> = Vec::new();
        if !data.is_empty() {
            items.extend(data.split(|&c| c == b'\n').map(line));
        }
        Value::list(items)
    } else {
        // A NUL would end the String: it is SOH.
        Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(
            &out.iter()
                .map(|&c| if c == 0 { 1 } else { c })
                .collect::<Vec<u8>>(),
        ))
    }
}

/// `os_system`: runs the command with `input` on its standard input and gives the exit status (`128 + n` for the signal `n`) and what
/// it wrote to its standard output and error.
pub(in crate::editor) fn run_command(
    argv: &[String],
    input: Option<Vec<u8>>,
) -> (i64, Option<Vec<u8>>) {
    use std::{
        io::{Read, Write},
        os::unix::process::ExitStatusExt,
        process::{Command, Stdio},
    };
    let Ok((mut reader, writer)) = std::io::pipe() else {
        return (-1, None);
    };
    let mut cmd = Command::new(&argv[0]);
    cmd.args(&argv[1..]);
    let Ok(err) = writer.try_clone() else {
        return (-1, None);
    };
    cmd.stdout(writer).stderr(err).stdin(if input.is_some() {
        Stdio::piped()
    } else {
        Stdio::null()
    });
    let Ok(mut child) = cmd.spawn() else {
        return (-1, None);
    };
    // The writers of the pipe in `cmd` must go, or the read never ends.
    drop(cmd);
    let feeder = input.map(|bytes| {
        let mut stdin = child.stdin.take().expect("a pipe");
        std::thread::spawn(move || {
            let _ = stdin.write_all(&bytes);
        })
    });
    let mut out = Vec::new();
    let _ = reader.read_to_end(&mut out);
    if let Some(f) = feeder {
        let _ = f.join();
    }
    let status = child.wait().map_or(-1, |s| {
        s.code()
            .map_or_else(|| 128 + i64::from(s.signal().unwrap_or(0)), i64::from)
    });
    (status, Some(out))
}

/// `id({expr})`: the address of the value (`%p`) as `0x1f`: that of the List, Dictionary, Blob or Partial itself, the number as it is for a
/// Number or a Boolean, the bits of a Float.
// shortcut: a NULL List or Dictionary has an address (rim has no NULL ones), when it matters
pub(super) fn f_id(_: &mut Editor, a: &[Value]) -> Value {
    let p: usize = match &a[0] {
        Value::Int(n) => *n as usize,
        Value::Float(f) => f.to_bits() as usize,
        Value::Bool(b) => usize::from(*b),
        Value::None => 0,
        Value::Str(s) => s.as_ptr() as usize,
        Value::Func(n) => n.as_ptr() as usize,
        Value::List(l) => super::value::Gc::as_ptr(l) as usize,
        Value::Dict(d) => super::value::Gc::as_ptr(d) as usize,
        Value::Blob(b) if b.borrow().null => 0,
        Value::Blob(b) => super::value::Gc::as_ptr(b) as usize,
        Value::Partial(p) => super::value::Gc::as_ptr(p) as usize,
    };
    Value::Str(format!("{p:#x}").into())
}
