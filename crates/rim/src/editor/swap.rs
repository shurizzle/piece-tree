//! Swap files (`memline.c`, `memfile.c`): a byte-compatible mirror of the buffer in Neovim's format
//! (block 0 `ZeroBlock`, pointer blocks, data blocks), created and synced where Neovim does it.

use std::fs::{self, OpenOptions};
use std::io::{Read, Write};
use std::path::Path;
use std::time::{SystemTime, UNIX_EPOCH};

use super::script::auevents::EVENT_SWAPEXISTS;
use super::script::{Value};
use super::Editor;

const PAGE: usize = 4096;
const ZERO_SIZE: usize = 1024;
const HEADER: usize = 24;
const INDEX: usize = 4;
const PB_MAX: usize = 170;
const FNAME_ORG: usize = 900;
const FNAME_NOCRYPT: usize = 898;
const B0_FNAME_OFF: usize = 2 + 10 + 4 * 4 + 40 + 40;

pub(in crate::editor) const SEA_NONE: u8 = 0;
pub(in crate::editor) const SEA_QUIT: u8 = 2;
pub(in crate::editor) const SEA_RECOVER: u8 = 3;
pub(in crate::editor) const SEA_READONLY: u8 = 4;

const CHOICE_READONLY: i64 = 1;
const CHOICE_EDIT: i64 = 2;
const CHOICE_RECOVER: i64 = 3;
const CHOICE_DELETE: i64 = 4;
const CHOICE_QUIT: i64 = 5;
const CHOICE_ABORT: i64 = 6;

/// The swap state of a buffer (`b_ml.ml_mfp` of Neovim).
#[derive(Default)]
pub struct Swap {
    /// `mf_fname`: the swap file of the buffer, when one is open.
    pub fname: Option<String>,
    /// `b_may_swap`: the buffer can create its swap file.
    pub may_swap: bool,
    /// `BF_RECOVERED`: the attention prompt is skipped once.
    pub recovered: bool,
}

/// What the editor keeps of the swap subsystem.
#[derive(Default)]
pub struct SwapState {
    /// `swap_exists_action`.
    pub exists_action: u8,
    /// `recoverymode`.
    pub recoverymode: bool,
    /// `updatescript`'s character counter for `'updatecount'`.
    pub count: usize,
}

fn long_to_char(n: i64, out: &mut [u8]) {
    let n = n as u32;
    out[..4].copy_from_slice(&n.to_le_bytes());
}

fn char_to_long(s: &[u8]) -> i64 {
    i64::from(u32::from_le_bytes([s[0], s[1], s[2], s[3]]))
}

/// Native byte order magic check, as `b0_magic_wrong`.
fn magic_ok(b: &[u8]) -> bool {
    let at = B0_FNAME_OFF + FNAME_ORG; // 1008
    b[at..at + 8] == 0x3031_3233i64.to_ne_bytes()
        && b[at + 8..at + 12] == 0x2021_2223i32.to_ne_bytes()
        && b[at + 12..at + 14] == (0x1213i16).to_ne_bytes()
        && b[at + 14] == 0x55
}

/// `copy_option_part`: the next part of `s` up to `seps`, a backslash before one takes it as is.
fn copy_option_part(s: &mut &str, seps: &str) -> String {
    let b = s.as_bytes();
    let is_sep = |c: u8| seps.as_bytes().contains(&c);
    let (mut out, mut i) = (Vec::new(), 0);
    while i < b.len() && !is_sep(b[i]) {
        if b[i] == b'\\' && b.get(i + 1).is_some_and(|&c| is_sep(c)) {
            i += 1;
        }
        out.push(b[i]);
        i += 1;
    }
    let len = out.len();
    if i < b.len() && b[i] != b',' {
        i += 1;
    }
    if b.get(i) == Some(&b',') {
        i += 1;
    }
    while b.get(i) == Some(&b' ') {
        i += 1;
    }
    *s = &s[i..];
    String::from_utf8_lossy(&out[..len]).into_owned()
}

fn path_tail(s: &str) -> usize {
    s.rfind('/').map_or(0, |i| i + 1)
}

fn concat_fnames(a: &str, b: &str) -> String {
    if a.is_empty() || a.ends_with('/') { format!("{a}{b}") } else { format!("{a}/{b}") }
}

fn home_replace(p: &str) -> String {
    match std::env::var("HOME") {
        Ok(h) if !h.is_empty() && p.starts_with(&h) && (p.len() == h.len() || p[h.len()..].starts_with('/')) => format!("~{}", &p[h.len()..]),
        _ => p.to_string(),
    }
}

fn username() -> String {
    match std::env::var("USER").or_else(|_| std::env::var("LOGNAME")) {
        Ok(u) if !u.is_empty() => u,
        _ => rustix::process::getuid().as_raw().to_string(),
    }
}

fn hostname() -> String {
    rustix::system::uname().nodename().to_string_lossy().into_owned()
}

fn resolve_symlink_fname(fname: &str) -> Option<String> {
    let mut tmp = fname.to_string();
    for _ in 0..99 {
        match fs::read_link(&tmp) {
            Ok(t) => {
                let t = t.to_string_lossy().into_owned();
                if t.starts_with('/') {
                    tmp = t;
                } else {
                    let i = path_tail(&tmp);
                    tmp = format!("{}{}", &tmp[..i], t);
                }
            }
            Err(_) => {
                if tmp == fname {
                    return None;
                }
                return Some(super::script::full_name(&tmp, true));
            }
        }
    }
    None
}

/// `makeswapname`.
fn makeswapname(fname: &str, dir: &str) -> String {
    let resolved = resolve_symlink_fname(fname);
    let fname_res = resolved.as_deref().unwrap_or(fname);
    if dir.len() > 1 && dir.ends_with("//") {
        let full = super::script::full_name(fname_res, true);
        let pct: String = full.chars().map(|c| if c == '/' { '%' } else { c }).collect();
        let base = format!("{}{}.swp", &dir[..dir.len() - 1], pct);
        return base;
    }
    let t = path_tail(fname_res);
    let (head, tail) = fname_res.split_at(t);
    let base = if dir == "." { format!(".{tail}.swp") } else { format!("{tail}.swp") };
    if dir == "." {
        format!("{head}{base}")
    } else if let Some(rel) = dir.strip_prefix("./") {
        if head.is_empty() {
            concat_fnames(rel, &base)
        } else {
            concat_fnames(&format!("{head}{rel}"), &base)
        }
    } else {
        concat_fnames(dir, &base)
    }
}

fn same_directory(a: &str, b: &str) -> bool {
    use std::os::unix::fs::MetadataExt;
    let dir = |p: &str| {
        let p = Path::new(p);
        let d = p.parent().filter(|d| !d.as_os_str().is_empty()).unwrap_or(Path::new("."));
        fs::metadata(d).ok().map(|m| (m.dev(), m.ino()))
    };
    match (dir(a), dir(b)) {
        (Some(x), Some(y)) => x == y,
        _ => false,
    }
}

/// `fnamecmp_ino`: true when the names are of different files.
fn fnamecmp_ino(fname_c: &str, fname_s: &str, ino_block0: i64) -> bool {
    use std::os::unix::fs::MetadataExt;
    let ino_c = fs::metadata(fname_c).ok().map(|m| m.ino()).unwrap_or(0);
    let ino_s = fs::metadata(fname_s).ok().map(|m| m.ino()).unwrap_or(ino_block0 as u64);
    if ino_c != 0 && ino_s != 0 {
        return ino_c != ino_s;
    }
    super::script::full_name(fname_c, true) != super::script::full_name(fname_s, true)
}

fn expand_env_path(s: &str) -> String {
    match s.strip_prefix('~') {
        Some(rest) if rest.is_empty() || rest.starts_with('/') => match std::env::var("HOME") {
            Ok(h) if !h.is_empty() => format!("{h}{rest}"),
            _ => s.to_string(),
        },
        _ => s.to_string(),
    }
}

struct Block0Info {
    version: String,
    user: String,
    host: String,
    fname_raw: String,
    pid: i64,
    ino: i64,
    dirty: bool,
    flags: u8,
}

fn read_block0(fname: &str) -> Option<Block0Info> {
    let mut f = fs::File::open(fname).ok()?;
    let mut b = [0u8; ZERO_SIZE];
    f.read_exact(&mut b).ok()?;
    if &b[..2] != b"b0" || !magic_ok(&b) {
        return None;
    }
    let field = |r: std::ops::Range<usize>| {
        let s = &b[r];
        String::from_utf8_lossy(&s[..memchr::memchr(0, s).unwrap_or(s.len())]).into_owned()
    };
    Some(Block0Info {
        version: field(2..12),
        user: field(28..68),
        host: field(68..108),
        fname_raw: String::from_utf8_lossy(&b[B0_FNAME_OFF..B0_FNAME_OFF + FNAME_ORG]).into_owned(),
        pid: char_to_long(&b[24..28]),
        ino: char_to_long(&b[20..24]),
        dirty: b[B0_FNAME_OFF + FNAME_ORG - 1] != 0,
        flags: b[B0_FNAME_OFF + FNAME_ORG - 2],
    })
}

/// `swapfile_proc_running`: the pid when the process still runs and the file is not from before a reboot.
pub(in crate::editor) fn swapfile_proc_running(pid: i64, fname: &str) -> i64 {
    let booted = fs::read_to_string("/proc/uptime").ok().and_then(|u| u.split_whitespace().next()?.parse::<f64>().ok());
    let mtime = fs::metadata(fname).ok().and_then(|m| m.modified().ok()).and_then(|t| t.duration_since(UNIX_EPOCH).ok());
    let now = SystemTime::now().duration_since(UNIX_EPOCH).map_or(0, |d| d.as_secs());
    if let (Some(up), Some(mt)) = (booted, mtime)
        && (mt.as_secs() as i64) < now as i64 - up as i64
    {
        return 0;
    }
    let running = pid > 0
        && rustix::process::Pid::from_raw(pid as i32).is_some_and(|p| !matches!(rustix::process::test_kill_process(p), Err(rustix::io::Errno::SRCH)));
    if running { pid } else { 0 }
}

/// `swapfile_unchanged`.
fn swapfile_unchanged(fname: &str) -> bool {
    let Some(info) = read_block0(fname) else { return false };
    if info.dirty || info.host.is_empty() || info.host != hostname() {
        return false;
    }
    info.pid != 0 && swapfile_proc_running(info.pid, fname) == 0
}

/// The `ZeroBlock` bytes of block 0.
fn zero_block(ffname: Option<&str>, swap_fname: &str, modified: bool, eol: piece_tree::LineEnding) -> [u8; ZERO_SIZE] {
    let mut b = [0u8; ZERO_SIZE];
    b[..2].copy_from_slice(b"b0");
    b[2..2 + 8].copy_from_slice(b"VIM 8.1\0");
    long_to_char(PAGE as i64, &mut b[12..16]);
    let meta = ffname.and_then(|p| fs::metadata(p).ok());
    let mtime = meta.as_ref().and_then(|m| m.modified().ok()).and_then(|t| t.duration_since(UNIX_EPOCH).ok()).map_or(0, |d| d.as_secs() as i64);
    let ino = {
        use std::os::unix::fs::MetadataExt;
        meta.as_ref().map_or(0, |m| m.ino() as i64)
    };
    long_to_char(mtime, &mut b[16..20]);
    long_to_char(ino, &mut b[20..24]);
    long_to_char(std::process::id() as i64, &mut b[24..28]);
    let u = username();
    let h = hostname();
    let ub = u.as_bytes();
    let hb = h.as_bytes();
    b[28..28 + ub.len().min(39)].copy_from_slice(&ub[..ub.len().min(39)]);
    b[68..68 + hb.len().min(39)].copy_from_slice(&hb[..hb.len().min(39)]);
    let ff = ffname.unwrap_or("");
    let mut name = if ff.is_empty() { String::new() } else { home_replace(ff) };
    // `set_b0_fname`: `~` becomes `~user`.
    if name.starts_with('~') {
        let u2 = username();
        let rest = &name[1..];
        if u2.len() + rest.len() < FNAME_NOCRYPT - 1 {
            name = format!("~{u2}{rest}");
        } else {
            name = ff.to_string();
        }
    }
    let nb = name.as_bytes();
    let n = nb.len().min(FNAME_NOCRYPT);
    b[B0_FNAME_OFF..B0_FNAME_OFF + n].copy_from_slice(&nb[..n]);
    // `b0_flags`: fileformat + 1, same-directory, and the 'fileencoding' when it fits.
    let ff_bit = match eol {
        piece_tree::LineEnding::CrLf => 2u8,
        piece_tree::LineEnding::Cr => 3,
        piece_tree::LineEnding::Lf => 1,
    };
    let mut flags = ff_bit;
    if let Some(ffn) = ffname
        && !ffn.is_empty()
        && same_directory(swap_fname, ffn)
    {
        flags |= 4;
    }
    const FENC: &str = "utf-8";
    if name.len() + FENC.len() < FNAME_NOCRYPT {
        let at = B0_FNAME_OFF + FNAME_NOCRYPT - FENC.len();
        b[at..at + FENC.len()].copy_from_slice(FENC.as_bytes());
        b[at - 1] = 0;
        flags |= 8;
    }
    b[B0_FNAME_OFF + FNAME_ORG - 2] = flags;
    b[B0_FNAME_OFF + FNAME_ORG - 1] = if modified { 0x55 } else { 0 };
    let at = B0_FNAME_OFF + FNAME_ORG;
    b[at..at + 8].copy_from_slice(&0x3031_3233i64.to_ne_bytes());
    b[at + 8..at + 12].copy_from_slice(&0x2021_2223i32.to_ne_bytes());
    b[at + 12..at + 14].copy_from_slice(&(0x1213i16).to_ne_bytes());
    b[at + 14] = 0x55;
    b
}

/// One pointer block entry: `(bnum, line_count, old_lnum, page_count)`.
type PtrEntry = (i64, i32, i32, i32);

fn pointer_block(entries: &[PtrEntry]) -> Vec<u8> {
    let mut b = vec![0u8; PAGE];
    b[..2].copy_from_slice(&0x7074u16.to_ne_bytes()); // PTR_ID
    b[2..4].copy_from_slice(&(entries.len() as u16).to_ne_bytes());
    b[4..6].copy_from_slice(&(PB_MAX as u16).to_ne_bytes());
    for (i, &(bnum, lc, old, pc)) in entries.iter().enumerate() {
        let at = 8 + i * 24;
        b[at..at + 8].copy_from_slice(&bnum.to_ne_bytes());
        b[at + 8..at + 12].copy_from_slice(&lc.to_ne_bytes());
        b[at + 12..at + 16].copy_from_slice(&old.to_ne_bytes());
        b[at + 16..at + 20].copy_from_slice(&pc.to_ne_bytes());
    }
    b
}

fn data_block(lines: &[&str], pages: usize, old_lnum: i32) -> Vec<u8> {
    let total = pages * PAGE;
    let mut b = vec![0u8; total];
    let used: usize = lines.iter().map(|l| l.len() + 1 + INDEX).sum();
    let text_total: usize = lines.iter().map(|l| l.len() + 1).sum();
    let txt_start = total - text_total;
    let free = total - HEADER - used;
    b[..2].copy_from_slice(&0x6461u16.to_ne_bytes()); // DATA_ID
    b[4..8].copy_from_slice(&(free as u32).to_ne_bytes());
    b[8..12].copy_from_slice(&(txt_start as u32).to_ne_bytes());
    b[12..16].copy_from_slice(&(total as u32).to_ne_bytes());
    b[16..24].copy_from_slice(&(lines.len() as i64).to_ne_bytes());
    let n = lines.len();
    let mut starts = vec![0usize; n];
    let mut at = txt_start;
    for i in (0..n).rev() {
        starts[i] = at;
        let l = lines[i];
        b[at..at + l.len()].copy_from_slice(l.as_bytes());
        at += l.len() + 1;
    }
    for (i, start) in starts.iter().enumerate() {
        let off = HEADER + i * INDEX;
        b[off..off + INDEX].copy_from_slice(&(*start as u32).to_ne_bytes());
    }
    // The deleted dummy line leaves its index slot at `db_txt_start - 1` in Neovim's block.
    let stale = HEADER + n * INDEX;
    if stale + INDEX <= txt_start {
        b[stale..stale + INDEX].copy_from_slice(&((txt_start - 1) as u32).to_ne_bytes());
    }
    let _ = old_lnum;
    b
}

/// `ml_open`'s blocks: block 0, the pointer tree and the data blocks of `lines`.
fn swap_bytes(ffname: Option<&str>, swap_fname: &str, lines: &[&str], modified: bool, eol: piece_tree::LineEnding) -> Vec<u8> {
    // Data blocks: filled from the first line, a new block when the next line does not fit one page.
    let mut data: Vec<(Vec<u8>, usize, i32, i32)> = Vec::new(); // (bytes, pages, line_count, old_lnum)
    let mut cur: Vec<&str> = Vec::new();
    let mut cur_need = 0usize;
    let mut first_line = 1i32;
    for (i, &line) in lines.iter().enumerate() {
        let need = line.len() + 1 + INDEX;
        if !cur.is_empty() && HEADER + cur_need + need > PAGE {
            let pages = PAGE.div_ceil(PAGE);
            data.push((data_block(&cur, pages, first_line), pages, cur.len() as i32, first_line));
            cur.clear();
            cur_need = 0;
            first_line = i as i32 + 1;
        }
        cur.push(line);
        cur_need += need;
    }
    if !cur.is_empty() {
        let need_total = HEADER + cur_need;
        let pages = need_total.div_ceil(PAGE).max(1);
        data.push((data_block(&cur, pages, first_line), pages, cur.len() as i32, first_line));
    }
    // Assign block numbers after block 0 and the root (block 1).
    let mut next_bnum = 2i64;
    let mut leaves: Vec<PtrEntry> = Vec::new();
    let mut blocks: Vec<(i64, Vec<u8>)> = Vec::new(); // (bnum, bytes)
    for (bytes, pages, lc, old) in data {
        let bnum = next_bnum;
        next_bnum += pages as i64;
        leaves.push((bnum, lc, old, pages as i32));
        blocks.push((bnum, bytes));
    }
    // Extra pointer levels above the leaves, then the root in block 1.
    let mut level = leaves;
    while level.len() > PB_MAX {
        let mut parent = Vec::new();
        for chunk in level.chunks(PB_MAX) {
            let bnum = next_bnum;
            next_bnum += 1;
            let lc: i32 = chunk.iter().map(|e| e.1).sum();
            let old = chunk[0].2;
            blocks.push((bnum, pointer_block(chunk)));
            parent.push((bnum, lc, old, 1));
        }
        level = parent;
    }
    let root = pointer_block(&level);
    let total_pages = next_bnum as usize;
    let mut out = vec![0u8; total_pages * PAGE];
    out[..ZERO_SIZE].copy_from_slice(&zero_block(ffname, swap_fname, modified, eol));
    out[PAGE..2 * PAGE].copy_from_slice(&root);
    for (bnum, bytes) in blocks {
        let at = bnum as usize * PAGE;
        out[at..at + bytes.len()].copy_from_slice(&bytes);
    }
    out
}

fn buf_lines(e: &Editor, id: usize) -> Option<Vec<String>> {
    let b = e.buffer(id)?;
    let t = b.doc.text();
    let s = t.slice(0..t.len()).into_owned();
    if s.is_empty() {
        Some(vec![String::new()])
    } else {
        Some(s.split('\n').map(str::to_string).collect())
    }
}

/// Where `findswapname` is called from.
enum Purpose<'a> {
    /// Creating: no old file name; prompt for an existing swap.
    Create,
    /// Renaming: the old name may be kept.
    Rename(&'a str),
}

impl Editor {
    /// `-r`/`-L`: recovery mode (no ATTENTION prompt).
    pub fn set_recoverymode(&mut self) {
        self.swap_state.recoverymode = true;
    }

    /// `did_set_swapfile`: create or delete the swap file of the current buffer.
    pub(in crate::editor) fn swap_did_set_swapfile(&mut self) {
        let id = self.buf.id;
        if self.buf.opts.swapfile && self.global_opts.updatecount != 0 {
            self.swap_open_file(id);
        } else {
            self.swap_close_file(id);
        }
    }

    /// `did_set_updatecount`: swap files are created for all buffers when the value becomes non-zero.
    pub(in crate::editor) fn swap_did_set_updatecount(&mut self, old: i64) {
        if old == 0 && self.global_opts.updatecount != 0 {
            let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
            for id in ids {
                let open = self.buffer(id).is_some_and(|b| !b.opts.readonly || b.modified);
                if open {
                    self.swap_open_file(id);
                }
            }
        }
    }

    /// `ml_open`: `b_may_swap` of a buffer just created.
    pub(in crate::editor) fn swap_init_buffer(&mut self, id: usize) {
        let (swf, dont) = self.buffer(id).map_or((false, true), |b| (b.opts.swapfile, b.opts.bt_dontwrite()));
        let uc = self.global_opts.updatecount != 0;
        if let Some(b) = self.buffer_mut(id) {
            b.swap.may_swap = !dont && swf && uc;
        }
    }

    /// `do_exedit`: the ATTENTION dialog is enabled while a file is loaded (`swap_exists_action = SEA_DIALOG`).
    pub(in crate::editor) fn swap_dialog_enter(&mut self) -> u8 {
        let saved = self.swap_state.exists_action;
        if self.swap_state.exists_action == SEA_NONE {
            self.swap_state.exists_action = 1;
        }
        saved
    }

    /// `handle_swap_exists`: `swap_exists_action` is reset after the file is loaded.
    pub(in crate::editor) fn swap_dialog_leave(&mut self, saved: u8) {
        self.swap_state.exists_action = saved;
    }

    /// `check_need_swap`: after reading a file (or a new file) into a buffer.
    pub(in crate::editor) fn swap_check_need_swap(&mut self, id: usize, newfile: bool) {
        let go = self.buffer(id).is_some_and(|b| b.swap.may_swap && (!b.opts.readonly || !newfile));
        if go {
            self.swap_open_file(id);
        }
    }

    /// `changed()`: create the swap file at the first change.
    pub(in crate::editor) fn swap_changed(&mut self, id: usize) {
        let go = self.buffer(id).is_some_and(|b| b.swap.may_swap && !b.opts.bt_dontwrite());
        if go {
            self.swap_open_file(id);
        }
    }

    /// `ml_open_file`: open the swap file of buffer `id` if it has none.
    pub(in crate::editor) fn swap_open_file(&mut self, id: usize) {
        let Some(b) = self.buffer(id) else { return };
        if b.swap.fname.is_some() || b.unloaded || !b.opts.swapfile || self.global_opts.updatecount == 0 || b.opts.bt_dontwrite() {
            return;
        }
        if b.path.is_none() {
            // An unnamed buffer has no swap file name (`makeswapname` with no name).
            if let Some(b) = self.buffer_mut(id) {
                b.swap.may_swap = false;
            }
            return;
        }
        let dirs = self.global_opts.directory.clone();
        let mut dirp = dirs.as_str();
        let mut found_existing_dir = false;
        let mut opened = false;
        while !dirp.is_empty() {
            let Some(fname) = self.findswapname(id, &mut dirp, Purpose::Create, &mut found_existing_dir) else { continue };
            let Some(ff) = self.buffer(id).and_then(|b| b.ffname()) else { break };
            let lines: Vec<String> = buf_lines(self, id).unwrap_or_default();
            let refs: Vec<&str> = lines.iter().map(String::as_str).collect();
            let modified = self.buffer(id).is_some_and(|b| b.modified);
            let eol = self.buffer(id).map_or(piece_tree::LineEnding::Lf, |b| b.doc.eol());
            let bytes = swap_bytes(Some(&ff), &fname, &refs, modified, eol);
            match OpenOptions::new().write(true).create_new(true).open(&fname).and_then(|mut f| f.write_all(&bytes)) {
                Ok(()) => {
                    if let Some(b) = self.buffer_mut(id) {
                        b.swap.fname = Some(fname.clone());
                    }
                    opened = true;
                    break;
                }
                Err(_) => {
                    // Another editor took the name: try the next directory (`findswapname` would have seen it).
                    continue;
                }
            }
        }
        if !opened && !self.global_opts.directory.is_empty() {
            let name = self.buffer(id).map_or_else(String::new, |b| b.name());
            self.error(format!("E303: Unable to open swap file for \"{name}\", recovery impossible"));
        }
        if let Some(b) = self.buffer_mut(id) {
            b.swap.may_swap = false;
        }
    }

    /// `ml_close_file` / `ml_close(buf, del_file)`: close (and delete) the swap file of `id`.
    pub(in crate::editor) fn swap_close_file(&mut self, id: usize) {
        let fname = self.buffer_mut(id).and_then(|b| b.swap.fname.take());
        if let Some(f) = fname {
            let _ = fs::remove_file(f);
        }
    }

    /// `ml_close(buf, del_file)` at unload: the swap file goes.
    pub(in crate::editor) fn swap_close_buffer(&mut self, id: usize) {
        self.swap_close_file(id);
    }

    /// `ml_close_all(true)` at a normal exit: every swap file is deleted.
    pub(in crate::editor) fn swap_close_all(&mut self) {
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        for id in ids {
            self.swap_close_file(id);
        }
        self.buf.swap.fname = None;
    }

    /// `unloads` of a buffer reused for another file: its swap file goes.
    pub(in crate::editor) fn swap_before_reuse_curbuf(&mut self) {
        let id = self.buf.id;
        self.swap_close_file(id);
    }

    /// Writes the swap file of `id` now; false on failure or no swap file.
    fn swap_write(&mut self, id: usize) -> bool {
        let Some(fname) = self.buffer(id).and_then(|b| b.swap.fname.clone()) else { return false };
        let Some(ff) = self.buffer(id).and_then(|b| b.ffname()) else { return false };
        let lines = buf_lines(self, id).unwrap_or_default();
        let refs: Vec<&str> = lines.iter().map(String::as_str).collect();
        let modified = self.buffer(id).is_some_and(|b| b.modified);
        let eol = self.buffer(id).map_or(piece_tree::LineEnding::Lf, |b| b.doc.eol());
        let bytes = swap_bytes(Some(&ff), &fname, &refs, modified, eol);
        fs::write(&fname, &bytes).is_ok()
    }

    /// `ml_sync_all`: sync the swap files of every loaded buffer.
    pub(in crate::editor) fn swap_sync_all(&mut self) {
        let ids: Vec<usize> = self.all_buffers().iter().filter(|b| !b.unloaded && b.swap.fname.is_some()).map(|b| b.id).collect();
        if self.buf.swap.fname.is_some() && !ids.contains(&self.buf.id) {
            self.swap_write(self.buf.id);
        }
        for id in ids {
            self.swap_write(id);
        }
    }

    /// `ml_preserve(buf, true, true)`: `:preserve`.
    pub(in crate::editor) fn swap_preserve(&mut self) {
        let id = self.buf.id;
        if self.buf.swap.fname.is_none() {
            self.error("E313: Cannot preserve, there is no swap file");
            return;
        }
        if self.swap_write(id) {
            self.info("File preserved");
        } else {
            self.error("E314: Preserve failed");
        }
    }

    /// `ml_timestamp`: the file time and name changed in block 0 (after `:w` or `:file`).
    pub(in crate::editor) fn swap_timestamp(&mut self, id: usize) {
        if self.buffer(id).is_some_and(|b| b.swap.fname.is_some()) {
            self.swap_write(id);
        }
    }

    /// `updatescript(c)`: after 'updatecount' typed characters, sync all swap files.
    pub(in crate::editor) fn swap_key_count(&mut self, bytes: usize) {
        let uc = self.global_opts.updatecount;
        if uc <= 0 {
            return;
        }
        self.swap_state.count += bytes;
        if self.swap_state.count >= uc as usize {
            self.swap_sync_all();
            self.swap_state.count = 0;
        }
    }

    /// `updatescript(0)` after 'updatetime' without a key: sync all swap files.
    pub fn swap_idle(&mut self) {
        self.swap_sync_all();
        self.swap_state.count = 0;
    }

    /// The swap file name of buffer `id` (`swapname()`).
    pub(in crate::editor) fn swap_name(&self, id: usize) -> String {
        self.buffer(id).filter(|b| !b.unloaded).and_then(|b| b.swap.fname.clone()).unwrap_or_default()
    }

    /// `makeswapname(fname, ffname, curbuf, dir)` with the first directory of 'directory' (`E768` of `check_overwrite`).
    pub(in crate::editor) fn swap_name_for_write(&self, fname: &str) -> String {
        let dirs = self.global_opts.directory.clone();
        let mut p = dirs.as_str();
        let mut dir = if dirs.is_empty() { String::new() } else { copy_option_part(&mut p, ",") };
        if dir.is_empty() {
            dir = ".".into();
        }
        makeswapname(fname, &dir)
    }

    /// `ml_setname`: the name of the buffer changed.
    pub(in crate::editor) fn swap_setname(&mut self, id: usize) {
        let Some(b) = self.buffer(id) else { return };
        if b.swap.fname.is_none() {
            if self.global_opts.updatecount != 0 && b.opts.swapfile {
                self.swap_open_file(id);
            }
            return;
        }
        let old = b.swap.fname.clone().unwrap_or_default();
        let dirs = self.global_opts.directory.clone();
        let mut dirp = dirs.as_str();
        let mut found_existing_dir = false;
        let mut success = false;
        let mut target = old.clone();
        while !dirp.is_empty() {
            let Some(fname) = self.findswapname(id, &mut dirp, Purpose::Rename(&old), &mut found_existing_dir) else { continue };
            if fname == old {
                success = true;
                break;
            }
            let newpath = format!("{fname}.tmp{}", std::process::id());
            let _ = fs::remove_file(&newpath);
            if fs::rename(&old, &newpath).is_ok() {
                if fs::rename(&newpath, &fname).is_ok() {
                    target = fname;
                    success = true;
                    break;
                }
                let _ = fs::rename(&newpath, &old);
            }
        }
        if success {
            if target != old {
                if let Some(b) = self.buffer_mut(id) {
                    b.swap.fname = Some(target);
                }
                self.swap_write(id);
            }
        } else {
            self.error("E302: Could not rename swap file");
        }
    }

    /// `findswapname`: the name to use in the next directory of `dirp`.
    fn findswapname(&mut self, id: usize, dirp: &mut &str, purpose: Purpose<'_>, found_existing_dir: &mut bool) -> Option<String> {
        let (file_in, buf_fname, ffname, is_help, recovered) = {
            let b = self.buffer(id)?;
            (b.path.clone(), b.name(), b.ffname(), b.opts.buftype == "help", b.swap.recovered)
        };
        let dir = copy_option_part(dirp, ",");
        let mut fname = makeswapname(&buf_fname, &dir);
        let old_fname = match purpose {
            Purpose::Rename(s) => Some(s.to_string()),
            Purpose::Create => None,
        };
        loop {
            if fname.is_empty() {
                fname = String::new();
                break;
            }
            if fs::symlink_metadata(&fname).is_err() {
                break;
            }
            if old_fname.as_deref() == Some(fname.as_str()) {
                break;
            }
            let first = fname.ends_with("wp");
            if first {
                let mut differ = false;
                if !self.swap_state.recoverymode
                    && !is_help
                    && !recovered
                    && let Some(info) = read_block0(&fname)
                {
                        let sw_fname = info.fname_raw.trim_end_matches('\0').to_string();
                        if info.flags & 4 != 0 {
                            let ff0 = ffname.as_deref().unwrap_or("");
                            let btail = &ff0[path_tail(ff0)..];
                            let stail = &sw_fname[path_tail(&sw_fname)..];
                            let ff = ffname.clone().unwrap_or_default();
                            if btail != stail || !same_directory(&fname, &ff) {
                                let expanded = expand_env_path(&sw_fname);
                                differ = fnamecmp_ino(&ff, &expanded, info.ino);
                            }
                        } else {
                            let expanded = expand_env_path(&sw_fname);
                            differ = fnamecmp_ino(&ffname.clone().unwrap_or_default(), &expanded, info.ino);
                        }
                }
                if !differ && !recovered && !self.buf.opts.shortmess('A') {
                    let mut choice = 0i64;
                    if file_in.as_ref().is_some_and(|p| p.exists()) && swapfile_unchanged(&fname) {
                        choice = CHOICE_DELETE;
                    }
                    let buf_fname_au = buf_fname.clone();
                    let has_au = choice == 0 && self.swap_state.exists_action != SEA_NONE && self.au.has_event(EVENT_SWAPEXISTS);
                    if has_au {
                        choice = self.swap_do_swapexists(id, &buf_fname_au, &fname);
                    }
                    if choice == 0 && self.swap_state.exists_action == SEA_READONLY {
                        choice = CHOICE_READONLY;
                    }
                    if choice == 0 {
                        let proc_running = read_block0(&fname).map(|i| swapfile_proc_running(i.pid, &fname) != 0).unwrap_or(false);
                        let fhname = home_replace(&fname);
                        let mut msg = self.attention_message(id, &fname, &fhname);
                        if self.swap_state.exists_action != SEA_NONE {
                            msg = format!("E325: ATTENTION\n{msg}Swap file \"{fhname}\" already exists!\n");
                            self.error_ml(msg, true);
                            choice = self.attention_choice(proc_running);
                        } else {
                            self.error("E325: ATTENTION");
                            self.info(msg);
                        }
                    }
                    match choice {
                        CHOICE_READONLY => {
                            if let Some(b) = self.buffer_mut(id) {
                                b.opts.readonly = true;
                            }
                        }
                        CHOICE_EDIT => {}
                        CHOICE_RECOVER => self.swap_state.exists_action = SEA_RECOVER,
                        CHOICE_DELETE => {
                            let _ = fs::remove_file(&fname);
                        }
                        CHOICE_QUIT => {
                            self.swap_state.exists_action = SEA_QUIT;
                        }
                        CHOICE_ABORT => {
                            self.swap_state.exists_action = SEA_QUIT;
                            self.got_int = true;
                        }
                        _ => {}
                    }
                    if choice != 0 && fs::symlink_metadata(&fname).is_err() {
                        break;
                    }
                }
            }
            // Permute the extension: .swp -> .swo ... .sva -> .svz ... .saa (E326).
            let mut bytes = fname.clone().into_bytes();
            let n = bytes.len();
            if bytes[n - 1] == b'a' {
                if bytes[n - 2] == b'a' {
                    self.error("E326: Too many swap files found");
                    fname.clear();
                    break;
                }
                bytes[n - 2] -= 1;
                bytes[n - 1] = b'z' + 1;
            }
            bytes[n - 1] -= 1;
            fname = String::from_utf8(bytes).unwrap_or_default();
        }
        if Path::new(&dir).is_dir() {
            *found_existing_dir = true;
        } else if !*found_existing_dir
            && dirp.is_empty()
            && let Err(e) = fs::create_dir_all(&dir)
        {
            self.error(format!("E303: Unable to create directory \"{dir}\" for swap file, recovery impossible: {e}"));
        }
        if fname.is_empty() { None } else { Some(fname) }
    }

    /// `attention_message`: the body of E325.
    fn attention_message(&mut self, id: usize, fname: &str, fhname: &str) -> String {
        let buf_fname = self.buffer(id).map_or_else(String::new, |b| b.name());
        let mut msg = format!("Found a swap file by the name \"{fhname}\"\n");
        msg.push_str(&swapfile_info_text(fname));
        msg.push_str(&format!("While opening file \"{buf_fname}\"\n"));
        let mtime = self.buffer(id).and_then(|b| b.path.as_ref()).and_then(|p| fs::metadata(p).ok()).and_then(|m| m.modified().ok()).and_then(|t| t.duration_since(UNIX_EPOCH).ok()).map(|d| d.as_secs());
        let swap_mtime = fs::metadata(fname).ok().and_then(|m| m.modified().ok()).and_then(|t| t.duration_since(UNIX_EPOCH).ok()).map(|d| d.as_secs());
        if let Some(x) = mtime {
            msg.push_str(&format!("             dated: {}\n", ctime(x)));
            if let Some(s) = swap_mtime
                && x > s
            {
                msg.push_str("      NEWER than swap file!\n");
            }
        } else {
            msg.push_str("      CANNOT BE FOUND");
        }
        msg.push_str("\n(1) Another program may be editing the same file.  If this is the case,\n    be careful not to end up with two different instances of the same\n    file when making changes.  Quit, or continue with caution.\n");
        msg.push_str("(2) An edit session for this file crashed.\n");
        msg.push_str("    If this is the case, use \":recover\" or \"nvim -r ");
        msg.push_str(&buf_fname);
        msg.push_str("\"\n    to recover the changes (see \":help recovery\").\n");
        msg.push_str("    If you did this already, delete the swap file \"");
        msg.push_str(fname);
        msg.push_str("\"\n    to avoid this message.\n");
        msg
    }

    /// The dialog of the ATTENTION prompt: the button number, the default (1) when no key comes.
    fn attention_choice(&mut self, proc_running: bool) -> i64 {
        let buttons = if proc_running {
            "&Open Read-Only\n&Edit anyway\n&Recover\n&Quit\n&Abort"
        } else {
            "&Open Read-Only\n&Edit anyway\n&Recover\n&Delete it\n&Quit\n&Abort"
        };
        let default = 1i64;
        let mut hotkeys = Vec::new();
        for b in buttons.split('\n') {
            let mut key = None;
            for c in b.chars() {
                if c == '&' {
                    continue;
                }
                if key.is_none() {
                    key = Some(c.to_lowercase().next().unwrap_or(c));
                }
            }
            hotkeys.push(key.unwrap_or(' '));
        }
        let saved = std::mem::replace(&mut self.dialog, true);
        let mut hit = None;
        while hit.is_none() {
            let Some(ev) = self.attention_key() else { hit = Some(default); break };
            use crate::keys::KeyCode;
            let ctrl = ev.modifiers.contains(crate::keys::KeyModifiers::CONTROL);
            hit = match ev.code {
                KeyCode::Enter => Some(default),
                KeyCode::Char('j' | 'm') if ctrl => Some(default),
                KeyCode::Escape => Some(0),
                KeyCode::Char('c') if ctrl => Some(0),
                KeyCode::Char(c) if !ctrl => {
                    let c = c.to_lowercase().next().unwrap_or(c);
                    hotkeys.iter().position(|&h| h == c).map(|i| i as i64 + 1)
                }
                _ => None,
            };
        }
        self.dialog = saved;
        let mut choice = hit.unwrap_or(default);
        if proc_running && choice >= 4 {
            choice += 1;
        }
        choice
    }

    fn attention_key(&mut self) -> Option<crate::keys::KeyEvent> {
        let normal = std::mem::take(&mut self.exec_normal);
        let ev = self.get_key(None, false);
        self.exec_normal = normal;
        ev
    }

    /// `do_swapexists`: the choice from `v:swapchoice` of the SwapExists autocommands.
    fn swap_do_swapexists(&mut self, id: usize, buf_fname: &str, fname: &str) -> i64 {
        self.vim_vars.borrow_mut().insert("swapname".into(), Value::Str(fname.into()));
        self.vim_vars.borrow_mut().insert("swapchoice".into(), Value::Str("".into()));
        self.apply_autocmds(EVENT_SWAPEXISTS, Some(buf_fname), None, false, Some(id));
        self.vim_vars.borrow_mut().insert("swapname".into(), Value::Str("".into()));
        let choice = match self.vim_vars.borrow().get("swapchoice") {
            Some(Value::Str(s)) => s.chars().next().unwrap_or('\0'),
            _ => '\0',
        };
        match choice {
            'o' => CHOICE_READONLY,
            'e' => CHOICE_EDIT,
            'r' => CHOICE_RECOVER,
            'd' => CHOICE_DELETE,
            'q' => CHOICE_QUIT,
            'a' => CHOICE_ABORT,
            _ => 0,
        }
    }
}

/// `swapfile_info`: the owner, date and block 0 fields shown by the ATTENTION message.
fn swapfile_info_text(fname: &str) -> String {
    let mut msg = String::new();
    if let Ok(m) = fs::metadata(fname) {
        use std::os::unix::fs::MetadataExt;
        if let Some(name) = uname_of(m.uid()) {
            msg.push_str(&format!("          owned by: {name}   dated: "));
        } else {
            msg.push_str("             dated: ");
        }
        let x = m.mtime();
        msg.push_str(&ctime(x as u64));
        msg.push('\n');
    }
    match read_block0(fname) {
        Some(b0) => {
            if b0.version.starts_with("VIM 3.0") {
                msg.push_str("         [from Vim version 3.0]");
            } else {
                msg.push_str("         file name: ");
                let name = b0.fname_raw.trim_end_matches('\0').split('\0').next().unwrap_or("");
                if name.is_empty() {
                    msg.push_str("[No Name]");
                } else {
                    msg.push_str(name);
                }
                msg.push_str(&format!("\n          modified: {}", if b0.dirty { "YES" } else { "no" }));
                if !b0.user.is_empty() {
                    msg.push_str(&format!("\n         user name: {}", b0.user));
                }
                if !b0.host.is_empty() {
                    if !b0.user.is_empty() {
                        msg.push_str("   host name: ");
                    } else {
                        msg.push_str("\n         host name: ");
                    }
                    msg.push_str(&b0.host);
                }
                if b0.pid != 0 {
                    msg.push_str(&format!("\n        process ID: {}", b0.pid));
                    if swapfile_proc_running(b0.pid, fname) != 0 {
                        msg.push_str(" (STILL RUNNING)");
                    }
                }
            }
        }
        None => {
            let mut f = match fs::File::open(fname) {
                Ok(f) => f,
                Err(_) => {
                    msg.push_str("         [cannot be opened]\n");
                    return msg;
                }
            };
            let mut b = [0u8; ZERO_SIZE];
            match f.read_exact(&mut b) {
                Ok(()) => {
                    if &b[..2] != b"b0" {
                        msg.push_str("         [does not look like a Nvim swap file]");
                    } else if memchr::memchr(0, &b[2..12]).is_none()
                        || memchr::memchr(0, &b[28..68]).is_none()
                        || memchr::memchr(0, &b[68..108]).is_none()
                        || memchr::memchr(0, &b[B0_FNAME_OFF..B0_FNAME_OFF + FNAME_ORG]).is_none()
                    {
                        msg.push_str("         [garbled strings (not nul terminated)]");
                    } else {
                        msg.push_str("\n         [not usable on this computer]");
                    }
                }
                Err(_) => msg.push_str("         [cannot be read]"),
            }
        }
    }
    msg.push('\n');
    msg
}

fn uname_of(uid: u32) -> Option<String> {
    if uid == rustix::process::getuid().as_raw() {
        return Some(username());
    }
    None
}

/// `os_ctime_r(..., true)`: the `ctime(3)` form without its trailing newline.
fn ctime(secs: u64) -> String {
    super::undo::ctime_string(secs as i64)
}


#[cfg(test)]
mod tests {
    use super::*;
    use crate::editor::tests::ed;
    use crate::editor::script::Value;

    fn temp_dir(name: &str) -> std::path::PathBuf {
        let d = std::env::temp_dir().join(format!("rim-swap-{name}-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        d
    }

    fn write_file(dir: &Path, name: &str, text: &str) -> std::path::PathBuf {
        let p = dir.join(name);
        fs::write(&p, text).unwrap();
        p
    }

    #[test]
    fn swap_names_follow_makeswapname() {
        assert_eq!(makeswapname("f.txt", "."), ".f.txt.swp");
        assert_eq!(makeswapname("d/f.txt", "."), "d/.f.txt.swp");
        assert_eq!(makeswapname("f.txt", "s"), "s/f.txt.swp");
        assert_eq!(makeswapname("f.txt", "./x"), "x/f.txt.swp");
        assert_eq!(makeswapname("d/f.txt", "./x"), "d/x/f.txt.swp");
        let cwd = std::env::current_dir().unwrap().join("f.txt");
        let pct: String = cwd.to_string_lossy().chars().map(|c| if c == '/' { '%' } else { c }).collect();
        assert_eq!(makeswapname("f.txt", "s//"), format!("s/{pct}.swp"));
    }

    #[test]
    fn rim_swap_bytes_match_neovim_fixture() {
        let want = include_bytes!("script/cases/swap_neovim.swp");
        let dir = temp_dir("fixture");
        let f = write_file(&dir, "f.txt", "alpha\nbeta\ngamma\n");
        let swap = dir.join("f.txt.swp");
        let got = swap_bytes(Some(f.to_str().unwrap()), swap.to_str().unwrap(), &["alpha", "beta", "gamma"], false, piece_tree::LineEnding::Lf);
        assert_eq!(got.len(), want.len());
        // Block 0: mask the user, host, pid, times, inode and the file name (whose directory differs); the flags, dirty
        // flag and magic numbers are compared.
        assert_eq!(&got[..16], &want[..16]);
        assert_eq!(got[1006..1024], want[1006..1024]);
        assert_eq!(&got[PAGE..], &want[PAGE..]);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swap_lifecycle_writes_syncs_and_deletes() {
        let dir = temp_dir("life");
        let f = write_file(&dir, "f.txt", "alpha\nbeta\ngamma\n");
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        let sw = dir.join("f.txt.swp");
        assert_eq!(e.swap_name(e.buf.id), sw.to_string_lossy());
        assert!(sw.is_file());
        let b0 = read_block0(sw.to_str().unwrap()).unwrap();
        assert!(b0.fname_raw.starts_with(dir.to_str().unwrap()));
        assert!(!b0.dirty);
        assert_eq!(b0.flags, 1 | 4 | 8);
        // The pointer tree has the three lines in one data block.
        let bytes = fs::read(&sw).unwrap();
        assert_eq!(bytes.len(), 3 * PAGE);
        assert_eq!(&bytes[PAGE..PAGE + 2], &0x7074u16.to_ne_bytes());
        assert_eq!(&bytes[2 * PAGE..2 * PAGE + 2], &0x6461u16.to_ne_bytes());
        e.do_cmdline(Some("call setline(1, 'ALPHA')".into()), false, false, false);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let bytes = fs::read(&sw).unwrap();
        assert!(bytes.windows(6).any(|w| w == b"ALPHA\0"));
        let b0 = read_block0(sw.to_str().unwrap()).unwrap();
        assert!(b0.dirty);
        e.do_cmdline(Some("bwipeout!".into()), false, false, false);
        assert!(!sw.exists());
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swap_exists_autocmd_runs_on_attention() {
        let dir = temp_dir("au");
        let f = write_file(&dir, "f.txt", "alpha\n");
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        let sw = dir.join("f.txt.swp");
        let saved = dir.join("saved.swp");
        fs::copy(&sw, &saved).unwrap();
        e.do_cmdline(Some("bdelete!".into()), false, false, false);
        fs::copy(&saved, &sw).unwrap();
        for c in ["let g:seen = ''", "autocmd SwapExists * let g:seen = v:swapname", "autocmd SwapExists * let v:swapchoice = 'e'"] {
            e.do_cmdline(Some(c.into()), false, false, false);
        }
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        // The autocmd saw the swap name and Edit anyway kept it.
        let seen = match e.vars.borrow().get("seen") {
            Some(Value::Str(s)) => s.to_string(),
            _ => String::new(),
        };
        assert_eq!(seen, sw.to_string_lossy());
        assert!(!e.buf.opts.readonly);
        assert_eq!(e.swap_name(e.buf.id), format!("{}.swo", sw.to_string_lossy().trim_end_matches(".swp")));
        assert!(sw.exists());
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swapinfo_reads_neovim_fixture_and_rim_swap() {
        let dir = temp_dir("info");
        let fixture = dir.join("neovim.swp");
        fs::write(&fixture, include_bytes!("script/cases/swap_neovim.swp")).unwrap();
        let mut e = ed("");
        e.do_cmdline(Some(format!("let g:si = swapinfo('{}')", fixture.display())), false, false, false);
        // The fixture was recorded from a temporary directory: compare only what does not depend on it.
        let d = match e.vars.borrow().get("si") {
            Some(Value::Dict(d)) => d.clone(),
            _ => panic!("no dict"),
        };
        let d = d.borrow();
        assert_eq!(d.get("version").map(Value::text), Some("VIM 8.1".to_string()));
        assert_eq!(d.get("dirty").map(Value::text), Some("0".to_string()));
        assert_eq!(d.get("user").map(Value::text), Some(username()));
        assert_eq!(d.get("host").map(Value::text), Some(hostname()));
        assert_eq!(d.get("fname").map(Value::text).map(|s| s.ends_with("/f.txt")), Some(true));
        let _ = fs::remove_dir_all(&dir);
    }
}
