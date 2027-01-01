//! Swap files (`memline.c`, `memfile.c`): a byte-compatible mirror of the buffer in Neovim's format
//! (block 0 `ZeroBlock`, pointer blocks, data blocks), created and synced where Neovim does it.

use std::fs::{self, OpenOptions};
use std::io::{Read, Seek, SeekFrom, Write};
use std::path::Path;
use std::time::{SystemTime, UNIX_EPOCH};

use super::Editor;
use super::script::Value;
use super::script::auevents::EVENT_SWAPEXISTS;

pub(in crate::editor) mod memline;

const PAGE: usize = 4096;
const ZERO_SIZE: usize = 1024;
const HEADER: usize = 24;
const INDEX: usize = 4;
const PB_MAX: usize = 170;
const FNAME_ORG: usize = 900;
const FNAME_NOCRYPT: usize = 898;
const B0_FNAME_OFF: usize = 2 + 10 + 4 * 4 + 40 + 40;

pub(in crate::editor) const SEA_NONE: u8 = 0;
pub(in crate::editor) const SEA_DIALOG: u8 = 1;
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
    /// The block tree of `memline.c`.
    pub ml: Option<memline::Memline>,
}

/// What the editor keeps of the swap subsystem.
pub struct SwapState {
    /// `swap_exists_action`.
    pub exists_action: u8,
    /// `recoverymode`.
    pub recoverymode: bool,
    /// `updatescript`'s character counter for `'updatecount'`.
    pub count: usize,
    /// Neovim's default `nvim.swapfile` `SwapExists` autocommand is still registered.
    pub default_swapfile: bool,
}

impl Default for SwapState {
    fn default() -> Self {
        Self {
            exists_action: 0,
            recoverymode: false,
            count: 0,
            default_swapfile: true,
        }
    }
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
    if a.is_empty() || a.ends_with('/') {
        format!("{a}{b}")
    } else {
        format!("{a}/{b}")
    }
}

fn home_replace(p: &str) -> String {
    match std::env::var("HOME") {
        Ok(h)
            if !h.is_empty()
                && crate::editor::script::expand::fname_prefix(p, &h)
                    .is_some_and(|r| r.is_empty() || r.starts_with('/')) =>
        {
            format!(
                "~{}",
                crate::editor::script::expand::fname_prefix(p, &h).unwrap_or_default()
            )
        }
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
    rustix::system::uname()
        .nodename()
        .to_string_lossy()
        .into_owned()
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
        let pct: String = full
            .chars()
            .map(|c| if c == '/' { '%' } else { c })
            .collect();
        let base = format!("{}{}.swp", &dir[..dir.len() - 1], pct);
        return base;
    }
    let t = path_tail(fname_res);
    let (head, tail) = fname_res.split_at(t);
    let base = if dir == "." {
        format!(".{tail}.swp")
    } else {
        format!("{tail}.swp")
    };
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
        let d = p
            .parent()
            .filter(|d| !d.as_os_str().is_empty())
            .unwrap_or(Path::new("."));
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
    let ino_s = fs::metadata(fname_s)
        .ok()
        .map(|m| m.ino())
        .unwrap_or(ino_block0 as u64);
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
    let booted = fs::read_to_string("/proc/uptime")
        .ok()
        .and_then(|u| u.split_whitespace().next()?.parse::<f64>().ok());
    let mtime = fs::metadata(fname)
        .ok()
        .and_then(|m| m.modified().ok())
        .and_then(|t| t.duration_since(UNIX_EPOCH).ok());
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map_or(0, |d| d.as_secs());
    if let (Some(up), Some(mt)) = (booted, mtime)
        && (mt.as_secs() as i64) < now as i64 - up as i64
    {
        return 0;
    }
    let running = pid > 0
        && rustix::process::Pid::from_raw(pid as i32).is_some_and(|p| {
            !matches!(
                rustix::process::test_kill_process(p),
                Err(rustix::io::Errno::SRCH)
            )
        });
    if running { pid } else { 0 }
}

/// `swapfile_unchanged`.
fn swapfile_unchanged(fname: &str) -> bool {
    let Some(info) = read_block0(fname) else {
        return false;
    };
    if info.dirty || info.host.is_empty() || info.host != hostname() {
        return false;
    }
    info.pid != 0 && swapfile_proc_running(info.pid, fname) == 0
}

/// The `ZeroBlock` bytes of block 0.
fn zero_block(
    ffname: Option<&str>,
    swap_fname: &str,
    modified: bool,
    eol: piece_tree::LineEnding,
) -> [u8; ZERO_SIZE] {
    let mut b = [0u8; ZERO_SIZE];
    b[..2].copy_from_slice(b"b0");
    b[2..2 + 8].copy_from_slice(b"VIM 8.1\0");
    long_to_char(PAGE as i64, &mut b[12..16]);
    let meta = ffname.and_then(|p| fs::metadata(p).ok());
    let mtime = meta
        .as_ref()
        .and_then(|m| m.modified().ok())
        .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
        .map_or(0, |d| d.as_secs() as i64);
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
    let mut name = if ff.is_empty() {
        String::new()
    } else {
        home_replace(ff)
    };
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
fn swap_bytes(
    ffname: Option<&str>,
    swap_fname: &str,
    lines: &[&str],
    modified: bool,
    eol: piece_tree::LineEnding,
) -> Vec<u8> {
    // Data blocks: filled from the first line, a new block when the next line does not fit one page.
    let mut data: Vec<(Vec<u8>, usize, i32, i32)> = Vec::new(); // (bytes, pages, line_count, old_lnum)
    let mut cur: Vec<&str> = Vec::new();
    let mut cur_need = 0usize;
    let mut first_line = 1i32;
    for (i, &line) in lines.iter().enumerate() {
        let need = line.len() + 1 + INDEX;
        if !cur.is_empty() && HEADER + cur_need + need > PAGE {
            let pages = PAGE.div_ceil(PAGE);
            data.push((
                data_block(&cur, pages, first_line),
                pages,
                cur.len() as i32,
                first_line,
            ));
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
        data.push((
            data_block(&cur, pages, first_line),
            pages,
            cur.len() as i32,
            first_line,
        ));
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
                let open = self
                    .buffer(id)
                    .is_some_and(|b| !b.opts.readonly || b.modified);
                if open {
                    self.swap_open_file(id);
                }
            }
        }
    }

    /// `ml_open` + `readfile`: the block tree of the buffer as Neovim builds it reading its lines.
    pub(in crate::editor) fn swap_init_memline(&mut self, id: usize, had_bytes: bool) {
        if !self.swap_enabled {
            return;
        }
        let lines = buf_lines(self, id).unwrap_or_default();
        let refs: Vec<&str> = lines.iter().map(String::as_str).collect();
        let mut ml = memline::Memline::new();
        // `readfile` calls `check_need_swap` before it reads the lines: the swap file opens first.
        let opens = self.global_opts.updatecount != 0
            && self.buffer(id).is_some_and(|b| {
                b.opts.swapfile
                    && !b.opts.bt_dontwrite()
                    && b.swap.fname.is_none()
                    && (!b.opts.readonly || !b.new_file)
            });
        if opens {
            ml.open_before_read();
        }
        ml.read_file(&refs, had_bytes);
        if let Some(b) = self.buffer_mut(id) {
            b.swap.ml = Some(ml);
        }
    }

    /// `ml_open`: `b_may_swap` of a buffer just created, and its block tree when it is not built yet.
    pub(in crate::editor) fn swap_init_buffer(&mut self, id: usize) {
        let (swf, dont) = self
            .buffer(id)
            .map_or((false, true), |b| (b.opts.swapfile, b.opts.bt_dontwrite()));
        let uc = self.global_opts.updatecount != 0;
        let need_ml = self
            .buffer(id)
            .is_some_and(|b| b.swap.ml.is_none() && b.path.is_some());
        if let Some(b) = self.buffer_mut(id) {
            b.swap.may_swap = !dont && swf && uc;
        }
        if need_ml && self.swap_enabled {
            let had_bytes = self.buffer(id).is_some_and(|b| !b.empty_at_open);
            self.swap_init_memline(id, had_bytes);
        }
    }

    /// The line operations of an edit, as Neovim's `ml_replace`/`ml_append`/`ml_delete` call them. Works only on the
    /// lines the edits touch (their byte ranges), never on the whole buffer.
    pub(in crate::editor) fn swap_memline_edit(
        &mut self,
        id: usize,
        before: &piece_tree::Text,
        after: &piece_tree::Text,
        edits: &[piece_tree::Edit],
    ) {
        if !self.swap_enabled || edits.is_empty() {
            return;
        }
        let Some(ml) = self.buffer_mut(id).and_then(|b| b.swap.ml.as_mut()) else {
            return;
        };
        let mut byte_shift = 0isize;
        let mut line_delta = 0isize;
        for e in edits {
            let orig_start = (e.start as isize - byte_shift) as usize;
            let orig_end = orig_start + e.old_len;
            let line_before = before.offset_to_line(orig_start.min(before.len()));
            let line_start = before.line_to_offset(line_before);
            let cur_line = (line_before as isize + line_delta).max(0) as usize;
            let old_text = if e.old_len > 0 {
                before.slice(orig_start..orig_end)
            } else {
                std::borrow::Cow::Borrowed("")
            };
            let repl = if e.new_len > 0 {
                after.slice(e.start..e.start + e.new_len)
            } else {
                std::borrow::Cow::Borrowed("")
            };
            let k_old = memchr::memchr_iter(b'\n', old_text.as_bytes()).count();
            let k_new = memchr::memchr_iter(b'\n', repl.as_bytes()).count();
            let starts_line = orig_start == line_start;
            let at_eof = e.old_len == 0 && orig_start == before.len();
            if e.old_len == 0 {
                if k_new == 0 {
                    let text = after
                        .line(cur_line.min(after.line_count() - 1))
                        .into_owned();
                    ml.replace_line((cur_line + 1) as i32, &text);
                } else if starts_line && repl.ends_with('\n') && !at_eof {
                    // Whole lines inserted before the existing line.
                    let mut parts: Vec<&str> = repl.split('\n').collect();
                    if parts.last() == Some(&"") {
                        parts.pop();
                    }
                    for (j, l) in parts.iter().enumerate() {
                        ml.append_line((cur_line + j) as i32, l);
                    }
                } else if at_eof && repl.starts_with('\n') {
                    // Lines appended after the last line (`append()` at the end).
                    let old_n = before.line_count();
                    let parts: Vec<&str> = repl.split('\n').skip(1).collect();
                    for (j, l) in parts.iter().enumerate() {
                        ml.append_line((old_n + j) as i32, l);
                    }
                } else {
                    // A line split by newline(s).
                    let first = after
                        .line(cur_line.min(after.line_count() - 1))
                        .into_owned();
                    ml.replace_line((cur_line + 1) as i32, &first);
                    for j in 1..=k_new {
                        let idx = (cur_line + j).min(after.line_count() - 1);
                        let text = after.line(idx).into_owned();
                        ml.append_line((cur_line + j) as i32, &text);
                    }
                }
                line_delta += k_new as isize;
                byte_shift += e.new_len as isize;
                continue;
            }
            let old_lines_raw =
                before.offset_to_line(orig_end - 1) as isize - line_before as isize + 1;
            let ends_nl = old_text.ends_with('\n');
            let mut old_lines = old_lines_raw as usize;
            if ends_nl && !starts_line {
                old_lines += 1;
            }
            let new_span = (old_lines as isize + k_new as isize - k_old as isize).max(0) as usize;
            if new_span == 0 {
                for _ in 0..old_lines {
                    ml.delete_line((cur_line + 1) as i32);
                }
            } else {
                let common = old_lines.min(new_span);
                for i in 0..common {
                    let idx = (cur_line + i).min(after.line_count() - 1);
                    let text = after.line(idx).into_owned();
                    ml.replace_line((cur_line + i + 1) as i32, &text);
                }
                for _ in common..old_lines {
                    ml.delete_line((cur_line + 1 + common) as i32);
                }
                for j in old_lines..new_span {
                    let idx = (cur_line + j).min(after.line_count() - 1);
                    let text = after.line(idx).into_owned();
                    ml.append_line((cur_line + j) as i32, &text);
                }
            }
            line_delta += k_new as isize - k_old as isize;
            byte_shift += e.new_len as isize - e.old_len as isize;
        }
    }

    /// `open_line`: `ml_append` of the new line `new` (0-based) without the indent `set_indent` puts back, `ml_replace` of
    /// it when it has one, then in Insert mode `ml_replace` of the line `head` it was split from. Then `changed()`.
    pub(in crate::editor) fn swap_ml_open_line(&mut self, new: usize, head: Option<usize>) {
        if !self.swap_enabled {
            return;
        }
        let id = self.buf.id;
        let text = self.buf.doc.text().clone();
        if let Some(ml) = self.buf.swap.ml.as_mut() {
            let line = text.line(new);
            let extra = line.trim_start_matches([' ', '\t']);
            ml.append_line(new as i32, extra);
            if extra.len() != line.len() {
                ml.replace_line(new as i32 + 1, &line);
            }
            if let Some(h) = head {
                ml.replace_line(h as i32 + 1, &text.line(h));
            }
        }
        self.swap_changed(id);
    }

    /// `do_join`: `ml_replace` of the joined line `first` (0-based), then `del_lines` of the `count` lines after it.
    pub(in crate::editor) fn swap_ml_join(&mut self, first: usize, count: usize) {
        if !self.swap_enabled {
            return;
        }
        let id = self.buf.id;
        let text = self.buf.doc.text().clone();
        if let Some(ml) = self.buf.swap.ml.as_mut() {
            ml.replace_line(first as i32 + 1, &text.line(first));
            for _ in 0..count {
                ml.delete_line(first as i32 + 2);
            }
        }
        self.swap_changed(id);
    }

    /// `do_exedit`: the ATTENTION dialog is enabled while a file is loaded (`swap_exists_action = SEA_DIALOG`).
    pub(in crate::editor) fn swap_dialog_enter(&mut self) -> u8 {
        let saved = self.swap_state.exists_action;
        if self.swap_state.exists_action == SEA_NONE {
            self.swap_state.exists_action = SEA_DIALOG;
        }
        saved
    }

    /// `handle_swap_exists`: `swap_exists_action` is reset after the file is loaded.
    pub(in crate::editor) fn swap_dialog_leave(&mut self, saved: u8) {
        self.swap_state.exists_action = saved;
    }

    /// `handle_swap_exists(old_curbuf)`: what the answer at the ATTENTION prompt asks for once the buffer is entered. "Quit" and
    /// "Abort" (`SEA_QUIT`) unload it and go back to `old`, or to a new empty buffer when `old` is none, gone or this buffer
    /// (made with the autocommands blocked); "Recover" recovers it from the swap file.
    pub(in crate::editor) fn handle_swap_exists(&mut self, old: Option<usize>) {
        match self.swap_state.exists_action {
            SEA_QUIT => {
                let cs = self.enter_cleanup();
                // don't want it again
                self.swap_state.exists_action = SEA_NONE;
                let cur = self.buf.id;
                let target = match old {
                    Some(o) if o != cur && self.buffer(o).is_some() => o,
                    _ => {
                        let id = self.new_scratch();
                        if let Some(b) = self.buffer_mut(id) {
                            b.listed = true;
                        }
                        id
                    }
                };
                self.switch_buffer_as(target, true, Some(super::bufdel::BufAction::Unload));
                self.unload_if_unused(cur, true);
                self.enter_events();
                self.leave_cleanup(cs);
            }
            SEA_RECOVER => {
                let cs = self.enter_cleanup();
                self.msgs.scroll = true;
                self.swap_recover(false);
                self.check_modelines();
                self.leave_cleanup(cs);
            }
            _ => {}
        }
        self.swap_state.exists_action = SEA_NONE;
    }

    /// `check_need_swap`: after reading a file (or a new file) into a buffer.
    pub(in crate::editor) fn swap_check_need_swap(&mut self, id: usize, newfile: bool) {
        let go = self
            .buffer(id)
            .is_some_and(|b| b.swap.may_swap && (!b.opts.readonly || !newfile));
        if go {
            self.swap_open_file(id);
        }
    }

    /// `changed()`: create the swap file at the first change.
    pub(in crate::editor) fn swap_changed(&mut self, id: usize) {
        let go = self
            .buffer(id)
            .is_some_and(|b| b.swap.may_swap && !b.opts.bt_dontwrite());
        if go {
            self.swap_open_file(id);
        }
    }

    /// `ml_open_file`: open the swap file of buffer `id` if it has none.
    pub(in crate::editor) fn swap_open_file(&mut self, id: usize) {
        let Some(b) = self.buffer(id) else { return };
        if b.swap.fname.is_some()
            || b.unloaded
            || !b.opts.swapfile
            || self.global_opts.updatecount == 0
            || b.opts.bt_dontwrite()
        {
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
            let Some(fname) =
                self.findswapname(id, &mut dirp, Purpose::Create, &mut found_existing_dir)
            else {
                continue;
            };
            let Some(ff) = self.buffer(id).and_then(|b| b.ffname()) else {
                break;
            };
            let modified = self.buffer(id).is_some_and(|b| b.modified);
            let eol = self
                .buffer(id)
                .map_or(piece_tree::LineEnding::Lf, |b| b.doc.eol());
            if self.buffer(id).is_some_and(|b| b.swap.ml.is_none()) {
                let had = self.buffer(id).is_some_and(|b| !b.empty_at_open);
                self.swap_init_memline(id, had);
            }
            let zero = zero_block(Some(&ff), &fname, modified, eol);
            let mut writes = Vec::new();
            let mut bytes = Vec::new();
            if let Some(ml) = self.buffer_mut(id).and_then(|b| b.swap.ml.as_mut()) {
                ml.upd_block0(&zero);
                writes = ml.take_writes();
            } else {
                let lines: Vec<String> = buf_lines(self, id).unwrap_or_default();
                let refs: Vec<&str> = lines.iter().map(String::as_str).collect();
                bytes = swap_bytes(Some(&ff), &fname, &refs, modified, eol);
            }
            let res = OpenOptions::new()
                .write(true)
                .create_new(true)
                .open(&fname)
                .and_then(|mut f| {
                    if writes.is_empty() {
                        f.write_all(&bytes)
                    } else {
                        for (off, data) in &writes {
                            f.seek(SeekFrom::Start(*off as u64))?;
                            f.write_all(data)?;
                        }
                        Ok(())
                    }
                });
            match res {
                Ok(()) => {
                    if let Some(b) = self.buffer_mut(id) {
                        b.swap.fname = Some(fname.clone());
                    }
                    opened = true;
                    break;
                }
                Err(_) => {
                    let _ = fs::remove_file(&fname);
                    // Another editor took the name: try the next directory (`findswapname` would have seen it).
                    continue;
                }
            }
        }
        if !opened && !self.global_opts.directory.is_empty() {
            let name = self.buffer(id).map_or_else(String::new, |b| b.name());
            self.error(format!(
                "E303: Unable to open swap file for \"{name}\", recovery impossible"
            ));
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

    /// Puts the written blocks into the swap file at their offsets (the file is not rewritten whole).
    fn write_writes(fname: &str, writes: &[(usize, Vec<u8>)]) -> bool {
        let Ok(mut f) = OpenOptions::new()
            .write(true)
            .create(true)
            .truncate(false)
            .open(fname)
        else {
            return false;
        };
        for (off, data) in writes {
            if f.seek(SeekFrom::Start(*off as u64)).is_err() || f.write_all(data).is_err() {
                return false;
            }
        }
        true
    }

    /// Writes the swap file of `id` now; `preserve`: `ml_preserve` (translates negative blocks), else `ml_sync_all`.
    fn swap_write(&mut self, id: usize, preserve: bool) -> bool {
        let Some(fname) = self.buffer(id).and_then(|b| b.swap.fname.clone()) else {
            return false;
        };
        let Some(ff) = self.buffer(id).and_then(|b| b.ffname()) else {
            return false;
        };
        let modified = self.buffer(id).is_some_and(|b| b.modified);
        let eol = self
            .buffer(id)
            .map_or(piece_tree::LineEnding::Lf, |b| b.doc.eol());
        let zero = zero_block(Some(&ff), &fname, modified, eol);
        if let Some(ml) = self.buffer_mut(id).and_then(|b| b.swap.ml.as_mut()) {
            ml.set_block0(&zero);
            if preserve {
                ml.preserve();
            } else {
                ml.sync_all();
            }
            let writes = ml.take_writes();
            return Self::write_writes(&fname, &writes);
        }
        let lines = buf_lines(self, id).unwrap_or_default();
        let refs: Vec<&str> = lines.iter().map(String::as_str).collect();
        let bytes = swap_bytes(Some(&ff), &fname, &refs, modified, eol);
        fs::write(&fname, &bytes).is_ok()
    }

    /// `ml_sync_all`: sync the swap files of every loaded buffer.
    pub(in crate::editor) fn swap_sync_all(&mut self) {
        let ids: Vec<usize> = self
            .all_buffers()
            .iter()
            .filter(|b| !b.unloaded && b.swap.fname.is_some())
            .map(|b| b.id)
            .collect();
        if self.buf.swap.fname.is_some() && !ids.contains(&self.buf.id) {
            self.swap_write(self.buf.id, false);
        }
        for id in ids {
            self.swap_write(id, false);
        }
    }

    /// `ml_preserve(buf, true, true)`: `:preserve`.
    pub(in crate::editor) fn swap_preserve(&mut self) {
        let id = self.buf.id;
        if self.buf.swap.fname.is_none() {
            self.error("E313: Cannot preserve, there is no swap file");
            return;
        }
        if self.swap_write(id, true) {
            self.info("File preserved");
        } else {
            self.error("E314: Preserve failed");
        }
    }

    /// `ml_timestamp`: the file time and name changed in block 0 (after `:w` or `:file`).
    pub(in crate::editor) fn swap_timestamp(&mut self, id: usize) {
        let Some(fname) = self.buffer(id).and_then(|b| b.swap.fname.clone()) else {
            return;
        };
        let Some(ff) = self.buffer(id).and_then(|b| b.ffname()) else {
            return;
        };
        let modified = self.buffer(id).is_some_and(|b| b.modified);
        let eol = self
            .buffer(id)
            .map_or(piece_tree::LineEnding::Lf, |b| b.doc.eol());
        let zero = zero_block(Some(&ff), &fname, modified, eol);
        if let Some(ml) = self.buffer_mut(id).and_then(|b| b.swap.ml.as_mut()) {
            ml.upd_block0(&zero);
            let writes = ml.take_writes();
            Self::write_writes(&fname, &writes);
        } else {
            self.swap_write(id, false);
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
        self.buffer(id)
            .filter(|b| !b.unloaded)
            .and_then(|b| b.swap.fname.clone())
            .unwrap_or_default()
    }

    /// `makeswapname(fname, ffname, curbuf, dir)` with the first directory of 'directory' (`E768` of `check_overwrite`).
    pub(in crate::editor) fn swap_name_for_write(&self, fname: &str) -> String {
        let dirs = self.global_opts.directory.clone();
        let mut p = dirs.as_str();
        let mut dir = if dirs.is_empty() {
            String::new()
        } else {
            copy_option_part(&mut p, ",")
        };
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
            let Some(fname) = self.findswapname(
                id,
                &mut dirp,
                Purpose::Rename(&old),
                &mut found_existing_dir,
            ) else {
                continue;
            };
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
                self.swap_timestamp(id);
            }
        } else {
            self.error("E302: Could not rename swap file");
        }
    }

    /// `findswapname`: the name to use in the next directory of `dirp`.
    fn findswapname(
        &mut self,
        id: usize,
        dirp: &mut &str,
        purpose: Purpose<'_>,
        found_existing_dir: &mut bool,
    ) -> Option<String> {
        let (file_in, buf_fname, ffname, is_help, recovered) = {
            let b = self.buffer(id)?;
            (
                b.path.clone(),
                b.name(),
                b.ffname(),
                b.opts.buftype == "help",
                b.swap.recovered,
            )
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
                    // `b0_fname` is a C string: the encoding and the flags at the end of its field are not part of it.
                    let sw_fname = info.fname_raw.split('\0').next().unwrap_or("").to_string();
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
                        differ =
                            fnamecmp_ino(&ffname.clone().unwrap_or_default(), &expanded, info.ino);
                    }
                }
                if !differ && !recovered && !self.buf.opts.shortmess('A') {
                    let mut choice = 0i64;
                    if file_in.as_ref().is_some_and(|p| p.exists()) && swapfile_unchanged(&fname) {
                        choice = CHOICE_DELETE;
                    }
                    let buf_fname_au = buf_fname.clone();
                    let has_au = choice == 0
                        && self.swap_state.exists_action != SEA_NONE
                        && (self.au.has_event(EVENT_SWAPEXISTS)
                            || self.swap_state.default_swapfile);
                    if has_au {
                        choice = self.swap_do_swapexists(id, &buf_fname_au, &fname);
                    }
                    if choice == 0 && self.swap_state.exists_action == SEA_READONLY {
                        choice = CHOICE_READONLY;
                    }
                    if choice == 0 {
                        let proc_running = read_block0(&fname)
                            .map(|i| swapfile_proc_running(i.pid, &fname) != 0)
                            .unwrap_or(false);
                        let fhname = home_replace(&fname);
                        let msg = self.attention_message(id, &fname, &fhname);
                        if self.swap_state.exists_action != SEA_NONE {
                            // `attention_message` gives `E325` (`emsg`), then `do_dialog` writes the rest over it from the
                            // command line row.
                            self.error("E325: ATTENTION");
                            let buttons = if proc_running {
                                "&Open Read-Only\n&Edit anyway\n&Recover\n&Quit\n&Abort"
                            } else {
                                "&Open Read-Only\n&Edit anyway\n&Recover\n&Delete it\n&Quit\n&Abort"
                            };
                            // `readfile` asks before it reads: while the prompt waits the buffer is still empty.
                            let shown = (self.buf.id == id).then(|| {
                                let doc = std::mem::replace(
                                    &mut self.buf.doc,
                                    piece_tree::Document::new(""),
                                );
                                (doc, self.win.line, self.win.col, self.win.top)
                            });
                            choice = super::script::inputfuncs::do_dialog(
                                self,
                                &format!("{msg}Swap file \"{fhname}\" already exists!"),
                                buttons,
                                1,
                            );
                            if let Some((doc, line, col, top)) = shown {
                                self.buf.doc = doc;
                                (self.win.line, self.win.col, self.win.top) = (line, col, top);
                            }
                            // `msg_reset_scroll`: the screen did not scroll, the row of the prompt is the one the next message goes
                            // below.
                            self.msgs.didout = true;
                            // compensate for missing "Delete it" button
                            if proc_running && choice >= 4 {
                                choice += 1;
                            }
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
                        // `msg_puts("\n")`, and `need_wait_return` (unless `msg_silent`).
                        _ => {
                            if self.scripts.msg_silent == 0 {
                                let keep = self.buf.opts.msg_history;
                                self.msgs.append(super::messages::Level::Info, "\n", keep);
                                self.msgs.nl_open = true;
                            }
                        }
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
            self.error(format!(
                "E303: Unable to create directory \"{dir}\" for swap file, recovery impossible: {e}"
            ));
        }
        if fname.is_empty() { None } else { Some(fname) }
    }

    /// `attention_message`: the body of E325.
    fn attention_message(&mut self, id: usize, fname: &str, fhname: &str) -> String {
        let buf_fname = self.buffer(id).map_or_else(String::new, |b| b.name());
        let mut msg = format!("Found a swap file by the name \"{fhname}\"\n");
        msg.push_str(&swapfile_info_text(fname));
        msg.push_str(&format!("While opening file \"{buf_fname}\"\n"));
        let mtime = self
            .buffer(id)
            .and_then(|b| b.path.as_ref())
            .and_then(|p| fs::metadata(p).ok())
            .and_then(|m| m.modified().ok())
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map(|d| d.as_secs());
        let swap_mtime = fs::metadata(fname)
            .ok()
            .and_then(|m| m.modified().ok())
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map(|d| d.as_secs());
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

    /// `do_swapexists`: the choice from `v:swapchoice` of the SwapExists autocommands.
    fn swap_do_swapexists(&mut self, id: usize, buf_fname: &str, fname: &str) -> i64 {
        self.vim_vars
            .borrow_mut()
            .insert("swapname".into(), Value::Str(fname.into()));
        self.vim_vars
            .borrow_mut()
            .insert("swapchoice".into(), Value::Str("".into()));
        // Neovim's default `nvim.swapfile` handler (runtime Lua): ignore a swap file of a running process of the same
        // user, pick Edit and show W325. User autocommands run after it and may change `v:swapchoice`.
        if self.swap_state.default_swapfile
            && let Some(info) = read_block0(fname)
        {
            let pid = swapfile_proc_running(info.pid, fname);
            if pid > 0 && info.user == username() {
                self.vim_vars
                    .borrow_mut()
                    .insert("swapchoice".into(), Value::Str("e".into()));
                self.info(format!("W325: Ignoring swapfile from Nvim process {pid}"));
            }
        }
        self.apply_autocmds(EVENT_SWAPEXISTS, Some(buf_fname), None, false, Some(id));
        self.vim_vars
            .borrow_mut()
            .insert("swapname".into(), Value::Str("".into()));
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

impl Editor {
    /// `set_swapcommand`: `v:swapcommand` for the SwapExists autocommands (`-c`/`+cmd`).
    pub fn set_swapcommand(&mut self, command: &str) {
        self.vim_vars.borrow_mut().insert(
            "swapcommand".into(),
            Value::Str(format!(":{command}\r").into()),
        );
    }

    /// `-r` without a file: `recover_names(NULL, false, list)` handed to `list_swaps`.
    pub fn recover_list_string(&mut self) -> String {
        let matches = self.recover_matches(None);
        self.recover_list_text(&matches)
    }

    /// `recover_names(fname, false, NULL, nr, ..)`: the swap files of the directories of 'directory'.
    fn recover_matches(&mut self, fname: Option<&str>) -> Vec<String> {
        use super::script::expand::{EW_FILE, EW_KEEPALL, EW_SILENT};
        let dirs = self.global_opts.directory.clone();
        let mut dirp = dirs.as_str();
        let mut out = Vec::new();
        let fname_res = fname.map(|f| resolve_symlink_fname(f).unwrap_or_else(|| f.to_string()));
        while !dirp.is_empty() {
            let dir = copy_option_part(&mut dirp, ",");
            let mut pats: Vec<String> = Vec::new();
            if fname.is_none() {
                if dir == "." {
                    pats.extend([
                        "*.sw?".to_string(),
                        ".*.sw?".to_string(),
                        ".sw?".to_string(),
                    ]);
                } else {
                    pats.extend([
                        concat_fnames(&dir, "*.sw?"),
                        concat_fnames(&dir, ".*.sw?"),
                        concat_fnames(&dir, ".sw?"),
                    ]);
                }
            } else if let Some(fr) = fname_res.as_deref() {
                if dir == "." {
                    let t = path_tail(fr);
                    let (head, tail) = fr.split_at(t);
                    pats.push(format!("{head}.{tail}.sw?"));
                    pats.push(format!("{fr}.sw?"));
                } else if dir.len() > 1 && dir.ends_with("//") {
                    let full = super::script::full_name(fr, true);
                    let pct: String = full
                        .chars()
                        .map(|c| if c == '/' { '%' } else { c })
                        .collect();
                    pats.push(format!("{}{}.sw?", &dir[..dir.len() - 1], pct));
                } else {
                    let tail = path_tail(fr);
                    let p = concat_fnames(&dir, &fr[tail..]);
                    pats.push(format!("{p}.sw?"));
                }
            }
            let patrefs: Vec<&str> = pats.iter().map(String::as_str).collect();
            let mut files = self
                .expand_wildcards(&patrefs, EW_KEEPALL | EW_FILE | EW_SILENT)
                .unwrap_or_default();
            if dirp.is_empty()
                && out.is_empty()
                && files.is_empty()
                && let Some(fr) = fname_res.as_deref()
            {
                let t = path_tail(fr);
                let (head, tail) = fr.split_at(t);
                let sw = format!("{head}.{tail}.swp");
                if std::path::Path::new(&sw).exists() {
                    files.push(sw);
                }
            }
            // The current buffer's own swap file is not a candidate.
            if let Some(own) = self.buf.swap.fname.clone() {
                files.retain(|f| {
                    !super::buffers::same_file(std::path::Path::new(&own), std::path::Path::new(f))
                });
            }
            out.extend(files);
        }
        out
    }

    /// `list_swaps` of `vim._core.swapfile`: `N. ` and the `format_swap` rows of each swap file, `-- none --` (no line break)
    /// when there is none.
    fn recover_list_text(&mut self, matches: &[String]) -> String {
        let mut out = String::from("Swap files found:\n");
        if matches.is_empty() {
            out.push_str("   -- none --");
        }
        for (i, f) in matches.iter().enumerate() {
            out.push_str(&format!(
                "{}. {}\n",
                i + 1,
                super::script::format_swap(self, f)
            ));
        }
        out
    }

    /// `:recover` and `-r file`: `ml_recover(checkext)`. True when the buffer holds the recovered text.
    pub fn swap_recover(&mut self, checkext: bool) -> bool {
        let was_recovery = self.swap_state.recoverymode;
        self.swap_state.recoverymode = true;
        let ok = self.swap_recover_inner(checkext);
        self.swap_state.recoverymode = was_recovery;
        ok
    }

    fn swap_recover_inner(&mut self, checkext: bool) -> bool {
        let bname = self.buf.path_name().unwrap_or_default();
        let len = bname.len();
        let directly = checkext
            && len >= 4
            && bname[len - 4..len - 2].eq_ignore_ascii_case(".s")
            && (b'a'..=b'w').contains(&bname.as_bytes()[len - 2].to_ascii_lowercase())
            && bname.as_bytes()[len - 1].is_ascii_alphabetic();
        let fname_used = if directly {
            bname.clone()
        } else {
            let matches = self.recover_matches(Some(&bname));
            if matches.is_empty() {
                self.error(format!("E305: No swap file found for {bname}"));
                return false;
            }
            if matches.len() == 1 {
                matches[0].clone()
            } else {
                // Several swap files: `select_swap` of `vim._core.swapfile` lets the user pick one with `vim.ui.select()`, then
                // `:recover! {swapfile}` waits in the typeahead.
                let items: Vec<String> = matches
                    .iter()
                    .map(|p| super::script::format_swap(self, p))
                    .collect();
                if let Some(i) = super::script::ui_select(self, "Select a swapfile:", &items) {
                    let cmd = format!("recover! {}\r", self.fname_escape(&matches[i]));
                    let k_command = super::mapping::MKey {
                        code: super::mapping::K_COMMAND,
                        mods: 0,
                    };
                    let keys = super::getchar::event_of(k_command)
                        .into_iter()
                        .chain(super::parse::text_keys(&cmd))
                        .map(|k| (k, true, false));
                    self.scripts.feedq.splice(0..0, keys);
                }
                return false;
            }
        };
        let Ok(bytes) = fs::read(&fname_used) else {
            self.error(format!("E306: Cannot open {fname_used}"));
            return false;
        };
        if bytes.len() < ZERO_SIZE {
            self.error_ml(
                format!("Unable to read block 0 from {fname_used}\nMaybe no changes were made or Nvim did not update the swap file."),
                true,
            );
            return false;
        }
        let host = String::from_utf8_lossy(&bytes[68..108])
            .split('\0')
            .next()
            .unwrap_or("")
            .to_string();
        if &bytes[2..9] == b"VIM 3.0" {
            self.info_whole(format!(
                "{fname_used} cannot be used with this version of Nvim.\nUse Vim version 3.0.\n"
            ));
            return false;
        }
        if &bytes[..2] != b"b0" {
            self.error(format!(
                "E307: {fname_used} does not look like a Nvim swap file"
            ));
            return false;
        }
        if !magic_ok(&bytes) {
            self.info_whole(format!(
                "{fname_used} cannot be used on this computer.\nThe file was created on {host},\nor the file has been damaged."
            ));
            return false;
        }
        let page_size = char_to_long(&bytes[12..16]) as usize;
        if page_size < 1048 {
            self.info_whole(format!(
                "{fname_used} has been damaged (page size is smaller than minimum value).\n"
            ));
            return false;
        }
        if directly {
            let raw = String::from_utf8_lossy(&bytes[B0_FNAME_OFF..B0_FNAME_OFF + FNAME_ORG])
                .into_owned();
            let name = raw.split('\0').next().unwrap_or("").to_string();
            let path = super::fname(&expand_env_path(&name));
            self.buf.path = Some(path);
            self.buf.sfname = None;
        }
        let info = read_block0(&fname_used);
        let (_info_pid, b0_mtime, b0_flags) = info
            .as_ref()
            .map_or((0, 0, 0u8), |i| (i.pid, 0i64, i.flags));
        let _ = b0_mtime;
        let b0_mtime = char_to_long(&bytes[16..20]);
        let ffname = self.buf.ffname();
        self.info_whole(format!(
            "Using swap file \"{}\"\n",
            home_replace(&fname_used)
        ));
        self.msg_end();
        let orig_name = ffname
            .as_deref()
            .map(home_replace)
            .unwrap_or_else(|| self.buf.name());
        self.info_whole(format!("Original file \"{orig_name}\"\n"));
        self.msg_end();
        // E308: original file date against the swap file's.
        let orig_meta = ffname.as_deref().and_then(|p| fs::metadata(p).ok());
        let swap_mtime = fs::metadata(&fname_used)
            .ok()
            .and_then(|m| m.modified().ok())
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map(|d| d.as_secs() as i64);
        if let Some(m) = &orig_meta {
            use std::os::unix::fs::MetadataExt;
            if swap_mtime.is_some_and(|s| m.mtime() > s) || m.mtime() != b0_mtime {
                self.error("E308: Warning: Original file may have been changed");
            }
        }
        let orig_lines: Option<Vec<String>> = ffname
            .as_deref()
            .and_then(|p| fs::read_to_string(p).ok())
            .map(|s| {
                let mut l: Vec<String> = s.split('\n').map(str::to_string).collect();
                if s.ends_with('\n') {
                    l.pop();
                }
                l
            });
        let mut errors = 0usize;
        let recovered = match read_swap_tree(&bytes, page_size, orig_lines.as_deref(), &mut errors)
        {
            Some(lines) => lines,
            None => return false,
        };
        // The name of the file from the swap file when recovering directly.
        let orig_ok = orig_lines.is_some();
        let modified = !orig_ok || orig_lines.as_deref() != Some(recovered.as_slice());
        let text = recovered.join("\n");
        let mut doc = piece_tree::Document::from_string(text.clone());
        if b0_flags & 3 != 0 {
            let ff = match b0_flags & 3 {
                2 => piece_tree::LineEnding::CrLf,
                3 => piece_tree::LineEnding::Cr,
                _ => piece_tree::LineEnding::Lf,
            };
            doc.set_eol(ff);
        }
        let had = !text.is_empty();
        self.buf.install(doc, true, had);
        // `changed_internal()` of `ml_recover`.
        self.buf.set_modified(modified);
        if modified {
            self.buf.changedtick += 1;
        }
        self.buf.save_file_ff();
        self.buf.swap.recovered = true;
        if let Some(b) = self.buffer_mut(self.buf.id) {
            b.swap.may_swap = false;
        }
        (self.win.line, self.win.col) = (0, 0);
        self.win.reset_view();
        if errors > 0 {
            self.info_whole(">>>>>>>>>>>>>\n".into());
            self.error("E312: Errors detected while recovering; look for lines starting with ???");
            self.info_whole("\nSee \":help E312\" for more information.\n>>>>>>>>>>>>>".into());
        } else {
            if modified {
                self.info_whole("Recovery completed. You should check if everything is OK.".into());
                self.msg_end();
                self.info_whole("(You might want to write out this file under another name\nand run diff with the original file to check for changes)".into());
            } else {
                self.info_whole("Recovery completed. Buffer contents equals file contents.".into());
                self.msg_end();
            }
            let running = info
                .as_ref()
                .map_or(0, |i| swapfile_proc_running(i.pid, &fname_used));
            let mut tail = String::from("You may want to delete the .swp file now.");
            if running > 0 {
                tail.push_str(&format!("\nNote: process STILL RUNNING: {running}"));
            }
            tail.push_str("\n\n");
            self.info_whole(tail);
        }
        let id = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_BUFREADPOST,
            None,
            ffname.as_deref(),
            false,
            Some(id),
        );
        let id = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_BUFWINENTER,
            None,
            ffname.as_deref(),
            false,
            Some(id),
        );
        true
    }
}

/// Read the block tree of a swap file as `ml_recover` does. `None` when block 1 is missing or not a pointer block.
fn read_swap_tree(
    bytes: &[u8],
    page_size: usize,
    orig: Option<&[String]>,
    errors: &mut usize,
) -> Option<Vec<String>> {
    let total = bytes.len() / page_size;
    let mut out: Vec<String> = Vec::new();
    #[allow(clippy::too_many_arguments)]
    fn walk(
        bytes: &[u8],
        page_size: usize,
        total: usize,
        bnum: usize,
        pages: usize,
        expected: Option<i32>,
        orig: Option<&[String]>,
        errors: &mut usize,
        out: &mut Vec<String>,
        depth: usize,
        root: bool,
    ) -> Result<(), ()> {
        let get = |bnum: usize, pages: usize| -> Option<&[u8]> {
            let start = bnum.checked_mul(page_size)?;
            let len = pages.checked_mul(page_size)?;
            bytes.get(start..start.checked_add(len)?)
        };
        if depth > 64 {
            *errors += 1;
            out.push("???MANY LINES MISSING".into());
            return Ok(());
        }
        let Some(blk) = get(bnum, pages).filter(|_| bnum < total) else {
            if root && bnum == 1 {
                return Err(());
            }
            *errors += 1;
            out.push("???MANY LINES MISSING".into());
            return Ok(());
        };
        let id = u16::from_ne_bytes([blk[0], blk[1]]);
        if id == 0x7074 {
            let mut count = u16::from_ne_bytes([blk[2], blk[3]]) as usize;
            let cmax = u16::from_ne_bytes([blk[4], blk[5]]) as usize;
            if cmax != PB_MAX {
                *errors += 1;
                out.push("???LINE COUNT WRONG".into());
            }
            if count > PB_MAX {
                *errors += 1;
                count = PB_MAX;
            }
            if count == 0 {
                *errors += 1;
                out.push("???EMPTY BLOCK".into());
                return Ok(());
            }
            if let Some(exp) = expected {
                let sum: i32 = (0..count)
                    .map(|i| {
                        i32::from_ne_bytes(blk[8 + i * 24 + 8..8 + i * 24 + 12].try_into().unwrap())
                    })
                    .sum();
                if sum != exp {
                    *errors += 1;
                    out.push("???LINE COUNT WRONG".into());
                }
            }
            for i in 0..count {
                let at = 8 + i * 24;
                let b = i64::from_ne_bytes(blk[at..at + 8].try_into().unwrap());
                let lc = i32::from_ne_bytes(blk[at + 8..at + 12].try_into().unwrap());
                let old = i32::from_ne_bytes(blk[at + 12..at + 16].try_into().unwrap());
                let pc = i32::from_ne_bytes(blk[at + 16..at + 20].try_into().unwrap());
                if b < 0 {
                    let ok = lc > 0
                        && old >= 1
                        && orig.is_some_and(|l| (old as usize - 1 + lc as usize) <= l.len());
                    if ok {
                        let l = orig.unwrap();
                        for line in &l[old as usize - 1..old as usize - 1 + lc as usize] {
                            out.push(line.clone());
                        }
                    } else {
                        *errors += 1;
                        out.push("???LINES MISSING".into());
                    }
                    continue;
                }
                let pc = if pc < 1 { 1 } else { pc as usize };
                if b as usize + pc > total {
                    *errors += 1;
                    out.push("???ILLEGAL BLOCK NUMBER".into());
                    continue;
                }
                walk(
                    bytes,
                    page_size,
                    total,
                    b as usize,
                    pc,
                    Some(lc),
                    orig,
                    errors,
                    out,
                    depth + 1,
                    false,
                )?;
            }
        } else if id == 0x6461 {
            let db_txt_start = u32::from_ne_bytes(blk[8..12].try_into().unwrap()) as usize;
            let mut db_txt_end = u32::from_ne_bytes(blk[12..16].try_into().unwrap()) as usize;
            let db_lines = i64::from_ne_bytes(blk[16..24].try_into().unwrap());
            let mut has_error = false;
            if pages * page_size != db_txt_end {
                *errors += 1;
                has_error = true;
                out.push("??? from here until ???END lines may be messed up".into());
                db_txt_end = pages * page_size;
            }
            if let Some(exp) = expected
                && i64::from(exp) != db_lines
            {
                *errors += 1;
                has_error = true;
                out.push("??? from here until ???END lines may have been inserted/deleted".into());
            }
            let end = db_txt_end.min(blk.len());
            let mut did_q = false;
            let mut i = 0i64;
            while i < db_lines {
                let idx_at = HEADER + i as usize * INDEX;
                if idx_at + INDEX > end || idx_at >= db_txt_start {
                    *errors += 1;
                    out.push("??? lines may be missing".into());
                    break;
                }
                let ts = (u32::from_ne_bytes(blk[idx_at..idx_at + INDEX].try_into().unwrap())
                    & 0x7fff_ffff) as usize;
                if ts <= HEADER || ts >= end {
                    *errors += 1;
                    if !did_q {
                        did_q = true;
                        out.push("???".into());
                    }
                } else {
                    did_q = false;
                    let rest = &blk[ts..end];
                    let n = memchr::memchr(0, rest).unwrap_or(rest.len());
                    out.push(String::from_utf8_lossy(&rest[..n]).into_owned());
                }
                i += 1;
            }
            if has_error {
                out.push("???END".into());
            }
        } else if root && bnum == 1 {
            return Err(());
        } else {
            *errors += 1;
            out.push("???BLOCK MISSING".into());
        }
        Ok(())
    }
    match walk(
        bytes, page_size, total, 1, 1, None, orig, errors, &mut out, 0, true,
    ) {
        Ok(()) => Some(out),
        Err(()) => None,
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
                let name = b0
                    .fname_raw
                    .trim_end_matches('\0')
                    .split('\0')
                    .next()
                    .unwrap_or("");
                if name.is_empty() {
                    msg.push_str("[No Name]");
                } else {
                    msg.push_str(name);
                }
                msg.push_str(&format!(
                    "\n          modified: {}",
                    if b0.dirty { "YES" } else { "no" }
                ));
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
    use crate::editor::script::Value;
    use crate::editor::tests::ed;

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
        // The current directory is read: no test may change it meanwhile.
        let _cwd = crate::editor::script::golden::CWD_LOCK.read();
        assert_eq!(makeswapname("f.txt", "."), ".f.txt.swp");
        assert_eq!(makeswapname("d/f.txt", "."), "d/.f.txt.swp");
        assert_eq!(makeswapname("f.txt", "s"), "s/f.txt.swp");
        assert_eq!(makeswapname("f.txt", "./x"), "x/f.txt.swp");
        assert_eq!(makeswapname("d/f.txt", "./x"), "d/x/f.txt.swp");
        let cwd = std::env::current_dir().unwrap().join("f.txt");
        let pct: String = cwd
            .to_string_lossy()
            .chars()
            .map(|c| if c == '/' { '%' } else { c })
            .collect();
        assert_eq!(makeswapname("f.txt", "s//"), format!("s/{pct}.swp"));
    }

    #[test]
    fn rim_swap_bytes_match_neovim_fixture() {
        let want = include_bytes!("script/cases/swap_neovim.swp");
        let dir = temp_dir("fixture");
        let f = write_file(&dir, "f.txt", "alpha\nbeta\ngamma\n");
        let swap = dir.join("f.txt.swp");
        let got = swap_bytes(
            Some(f.to_str().unwrap()),
            swap.to_str().unwrap(),
            &["alpha", "beta", "gamma"],
            false,
            piece_tree::LineEnding::Lf,
        );
        assert_eq!(got.len(), want.len());
        // Block 0: mask the user, host, pid, times, inode and the file name (whose directory differs); the flags, dirty
        // flag and magic numbers are compared.
        assert_eq!(&got[..16], &want[..16]);
        assert_eq!(got[1006..1024], want[1006..1024]);
        assert_eq!(&got[PAGE..], &want[PAGE..]);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn memline_port_matches_neovim_swap_bytes() {
        let want = include_bytes!("script/cases/swap_neovim.swp");
        let dir = temp_dir("mlfixture");
        let f = write_file(&dir, "f.txt", "alpha\nbeta\ngamma\n");
        let swap = dir.join("f.txt.swp");
        let mut ml = memline::Memline::new();
        ml.read_file(&["alpha", "beta", "gamma"], true);
        let zero = zero_block(
            Some(f.to_str().unwrap()),
            swap.to_str().unwrap(),
            false,
            piece_tree::LineEnding::Lf,
        );
        ml.set_block0(&zero);
        assert!(ml.preserve());
        let got = ml.bytes();
        assert_eq!(got.len(), want.len());
        assert_eq!(got[1006..1024], want[1006..1024]);
        assert_eq!(&got[PAGE..], &want[PAGE..]);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn memline_port_matches_neovim_multiblock_swap_bytes() {
        let want = include_bytes!("script/cases/swap_neovim_multiblock.swp");
        let dir = temp_dir("mlmb");
        let f = write_file(&dir, "f.txt", "");
        let swap = dir.join("f.txt.swp");
        let line = "x".repeat(1000);
        let lines: Vec<&str> = (0..30).map(|_| line.as_str()).collect();
        let mut ml = memline::Memline::new();
        ml.read_file(&lines, true);
        let zero = zero_block(
            Some(f.to_str().unwrap()),
            swap.to_str().unwrap(),
            false,
            piece_tree::LineEnding::Lf,
        );
        ml.set_block0(&zero);
        assert!(ml.preserve());
        let got = ml.bytes();
        assert_eq!(got.len(), want.len());
        assert_eq!(got[1006..1024], want[1006..1024]);
        for (i, (a, b)) in got.iter().zip(want.iter()).enumerate().skip(PAGE) {
            if a != b {
                panic!(
                    "first diff at {i} block {} off {} got {:?} want {:?}",
                    i / PAGE,
                    i % PAGE,
                    &got[i..(i + 16).min(got.len())],
                    &want[i..(i + 16).min(want.len())]
                );
            }
        }
        let _ = fs::remove_dir_all(&dir);
    }

    /// Compare a swap image past block 0 with a Neovim fixture, naming the first differing byte.
    fn assert_swap_eq(got: &[u8], want: &[u8]) {
        for (i, (a, b)) in got.iter().zip(want.iter()).enumerate().skip(PAGE) {
            if a != b {
                panic!(
                    "first diff at {i} block {} off {} got {:?} want {:?}",
                    i / PAGE,
                    i % PAGE,
                    &got[i..(i + 16).min(got.len())],
                    &want[i..(i + 16).min(want.len())]
                );
            }
        }
        assert_eq!(got.len(), want.len());
    }

    #[test]
    fn memline_port_matches_neovim_pointer_split() {
        // 700 lines of 1000 bytes: 175 data blocks, more than one pointer block holds, so block 1 gets a level.
        let want = include_bytes!("script/cases/swap_neovim_ptrsplit.swp");
        let line = "x".repeat(1000);
        let lines: Vec<&str> = (0..700).map(|_| line.as_str()).collect();
        let mut ml = memline::Memline::new();
        ml.open_before_read();
        ml.read_file(&lines, true);
        // The `ml_get` calls of `nvim --clean f.txt` (traced with lldb) move blocks in the hash order the syncs walk:
        // `beginline` after `readfile`, a Lua `nvim_buf_get_lines` of the last line, `check_cursor_col`, then
        // `do_modelines` (the first five lines, the last five from the end) and the cursor line again.
        for l in [1, 700, 1]
            .into_iter()
            .chain(1..=5)
            .chain((696..=700).rev())
            .chain([1])
        {
            ml.get(l);
        }
        ml.set_block0(&[0u8; 1024]);
        assert!(ml.preserve());
        assert_swap_eq(&ml.bytes(), want);
    }

    #[test]
    fn memline_port_matches_neovim_block_delete_and_reuse_reads() {
        // The calls of `nvim --clean f.txt` with `deletebufline('%', 5, 8)` and `append(4, ['NEW1', 'NEW2'])`, as lldb
        // traced them: the reads move blocks in the hash order, which picks the numbers `:preserve` gives.
        let want = include_bytes!("script/cases/swap_neovim_blockreuse.swp");
        let line = "x".repeat(1000);
        let lines: Vec<&str> = (0..30).map(|_| line.as_str()).collect();
        let mut ml = memline::Memline::new();
        ml.open_before_read();
        ml.read_file(&lines, true);
        for l in READS_AFTER_OPEN_30 {
            ml.get(l);
        }
        // `u_save` reads the lines it saves, then they are deleted.
        for l in 5..=8 {
            ml.get(l);
        }
        for _ in 0..4 {
            ml.delete_line(5);
        }
        ml.get(0);
        ml.find(1);
        ml.append_line(4, "NEW1");
        ml.append_line(5, "NEW2");
        ml.find(1);
        ml.find(1);
        ml.get(1);
        ml.get(2);
        ml.set_block0(&[0u8; 1024]);
        assert!(ml.preserve());
        assert_swap_eq(&ml.bytes(), want);
    }

    /// The reads `nvim --clean f.txt` makes on a 30-line file after `readfile` (lldb trace): `beginline`, the Lua
    /// filetype check of the last line, `check_cursor_col`, `do_modelines`, `check_cursor_col`.
    const READS_AFTER_OPEN_30: [i32; 14] = [1, 30, 1, 1, 2, 3, 4, 5, 30, 29, 28, 27, 26, 1];

    /// Replays traced reads on a buffer's mirror: `n` is `ml_get(n)`, `-n` `ml_find_line_or_offset` reaching line `n`.
    fn ml_reads(e: &mut Editor, gets: &[i32]) {
        let id = e.buf.id;
        let ml = e.buffer_mut(id).and_then(|b| b.swap.ml.as_mut()).unwrap();
        for &l in gets {
            if l < 0 { ml.find(-l) } else { ml.get(l) }
        }
    }

    #[test]
    fn memline_port_matches_neovim_block_delete_before_preserve() {
        // Deleting a whole data block (`mf_free` of a negative block) before the first `:preserve`: Neovim leaves the
        // block of lines 5-8 negative in the pointer block (its translation is skipped by the hash walk of `mf_sync`).
        let want = include_bytes!("script/cases/swap_neovim_blockdelete.swp");
        let dir = temp_dir("mlbd");
        let f = write_file(&dir, "f.txt", &("x".repeat(1000) + "\n").repeat(30));
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        // `u_save` reads the lines it saves; `deleted_lines_mark` walks to line 9 by blocks.
        ml_reads(&mut e, &READS_AFTER_OPEN_30);
        ml_reads(&mut e, &[9, 10, 11, 12]);
        e.do_cmdline(
            Some("call deletebufline('%', 9, 12)".into()),
            false,
            false,
            false,
        );
        ml_reads(&mut e, &[0, -1, -5]);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let got = fs::read(dir.join("f.txt.swp")).unwrap();
        assert_swap_eq(&got, want);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn line_split_join_open_and_delete_make_neovims_memline_calls() {
        // Each command on a fresh 30-line file (1000-byte lines, so the blocks are full), then `:preserve`, against
        // Neovim's swap file. The reads (`ml_get`, `ml_find_line_or_offset`) Neovim makes before and after the
        // command are replayed from its lldb trace; the line operations come from rim.
        type Case<'a> = (&'a str, &'a [u8], &'a str, &'a [i32], &'a [i32]);
        let cases: &[Case] = &[
            // Enter inside line 3: `open_line` appends the rest, then replaces the head.
            (
                "enter",
                include_bytes!("script/cases/swap_neovim_enter.swp"),
                "exe \"normal! 3G5|i\\<CR>\\<Esc>\"",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 3, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
                    3, 3, 3, 3, 3, 3,
                ],
                &[-1, 4, 3, 4, 5, 4, 4, 4, 4, 4, 4],
            ),
            // `J`: `do_join` replaces line 3 (too long for its block: the flush appends and deletes it), then deletes line 4.
            (
                "join",
                include_bytes!("script/cases/swap_neovim_join.swp"),
                "normal! 3GJ",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 3, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 4, 3, 4, -1, 3,
                ],
                &[3, 3, 3, 3, 4, 3],
            ),
            // `:join` of three lines: one `ml_replace`, then `del_lines` of the two others.
            (
                "join3",
                include_bytes!("script/cases/swap_neovim_join3.swp"),
                "3,5join",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 3, 4, 5, 3, 4, -1, 5, -1, 4, 3,
                ],
                &[3, 3],
            ),
            // `o`: `open_line` appends an empty line, the line above is not replaced (Normal mode).
            (
                "openb",
                include_bytes!("script/cases/swap_neovim_openb.swp"),
                "exe \"normal! 3Go\\<Esc>\"",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 3, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 3,
                ],
                &[4, -1, 4, 4, 3, 4, 5, 4, 4, 4, 4, 4, 4],
            ),
            // `O`: `open_line` appends after line 2.
            (
                "opena",
                include_bytes!("script/cases/swap_neovim_opena.swp"),
                "exe \"normal! 3GO\\<Esc>\"",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 3, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 3,
                ],
                &[3, -1, 3, 3, 3, 4, 5, 3, 3, 3, 3, 3, 3],
            ),
            // `3dd`: `del_lines` deletes line 3 three times.
            (
                "dd3",
                include_bytes!("script/cases/swap_neovim_dd3.swp"),
                "normal! 3G3dd",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 3, 3, 3, 3, 3, 2, 3, 2, 3, 3, 3, 5, 5, 5, 5, 5, 5, 3,
                    3, 4, 4, 5, 5, 3, 4, 5,
                ],
                &[-1, 3, 3, 3, 3, 3, 3, 4],
            ),
            // `dd` on the last line deletes it alone (the line above is not rewritten).
            (
                "ddlast",
                include_bytes!("script/cases/swap_neovim_ddlast.swp"),
                "normal! Gdd",
                &[
                    1, 30, 30, 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 30, 30, 29, 29, 28, 28, 27, 27,
                    26, 26, 1, 1, 1, 1, 2, 1, 30, 30, 30, 30, 30, 29, 30, 30, 30, 30, 30, 30, 30,
                    30, 30, 30, 30, 30,
                ],
                &[
                    -1, -5, -9, -13, -17, -21, -25, -29, 29, 29, 29, 29, 29, 29, 28, 29, 29,
                ],
            ),
        ];
        let text: String = (0..30)
            .map(|i| format!("{i:04}{}\n", "y".repeat(996)))
            .collect();
        let mut failed = Vec::new();
        for &(name, want, cmd, pre, post) in cases {
            let dir = temp_dir(&format!("ml{name}"));
            let f = write_file(&dir, "f.txt", &text);
            let mut e = ed("");
            e.swap_enabled = true;
            e.global_opts.directory = dir.to_string_lossy().into_owned();
            e.set_updatecount(200);
            e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
            ml_reads(&mut e, pre);
            e.do_cmdline(Some(cmd.into()), false, false, false);
            ml_reads(&mut e, post);
            e.do_cmdline(Some("preserve".into()), false, false, false);
            let got = fs::read(dir.join("f.txt.swp")).unwrap();
            let r = std::panic::catch_unwind(|| assert_swap_eq(&got, want));
            let _ = fs::remove_dir_all(&dir);
            if r.is_err() {
                failed.push(name);
            }
        }
        assert!(failed.is_empty(), "failed: {failed:?}");
    }

    #[test]
    fn memline_port_matches_neovim_swap_bytes_after_edits() {
        let want = include_bytes!("script/cases/swap_neovim_edits.swp");
        let dir = temp_dir("mledit");
        let f = write_file(&dir, "f.txt", &("x".repeat(1000) + "\n").repeat(30));
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        e.do_cmdline(
            Some("call setline(2, 'REPLACED')".into()),
            false,
            false,
            false,
        );
        e.do_cmdline(
            Some("call append(4, ['NEW1', 'NEW2'])".into()),
            false,
            false,
            false,
        );
        e.do_cmdline(
            Some("call deletebufline('%', 6, 7)".into()),
            false,
            false,
            false,
        );
        e.do_cmdline(
            Some("call deletebufline('%', 10, 13)".into()),
            false,
            false,
            false,
        );
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let sw = dir.join("f.txt.swp");
        let got = fs::read(&sw).unwrap();
        assert_eq!(got.len(), want.len(), "msgs={:?}", e.msgs.text());
        for (i, (a, b)) in got.iter().zip(want.iter()).enumerate().skip(PAGE) {
            if a != b {
                panic!(
                    "first diff at {i} block {} off {} got {:?} want {:?} msgs={:?}",
                    i / PAGE,
                    i % PAGE,
                    &got[i..(i + 16).min(got.len())],
                    &want[i..(i + 16).min(want.len())],
                    e.msgs.text()
                );
            }
        }
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn memline_port_matches_neovim_swap_bytes_after_block_delete_and_reuse() {
        let want = include_bytes!("script/cases/swap_neovim_blockreuse.swp");
        let dir = temp_dir("mlbr");
        let f = write_file(&dir, "f.txt", &("x".repeat(1000) + "\n").repeat(30));
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        // rim's mirror sees the line edits, not the reads: the reads Neovim makes (traced with lldb, see
        // `memline_port_matches_neovim_block_delete_and_reuse_reads`) are replayed around the commands.
        ml_reads(&mut e, &READS_AFTER_OPEN_30);
        ml_reads(&mut e, &[5, 6, 7, 8]);
        e.do_cmdline(
            Some("call deletebufline('%', 5, 8)".into()),
            false,
            false,
            false,
        );
        ml_reads(&mut e, &[0, -1]);
        e.do_cmdline(
            Some("call append(4, ['NEW1', 'NEW2'])".into()),
            false,
            false,
            false,
        );
        ml_reads(&mut e, &[-1, -1, 1, 2]);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let sw = dir.join("f.txt.swp");
        let got = fs::read(&sw).unwrap();
        assert_eq!(got.len(), want.len(), "msgs={:?}", e.msgs.text());
        for (i, (a, b)) in got.iter().zip(want.iter()).enumerate().skip(PAGE) {
            if a != b {
                panic!(
                    "first diff at {i} block {} off {} got {:?} want {:?}",
                    i / PAGE,
                    i % PAGE,
                    &got[i..(i + 16).min(got.len())],
                    &want[i..(i + 16).min(want.len())]
                );
            }
        }
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swap_edits_on_a_large_buffer_touch_only_the_line() {
        let dir = temp_dir("perf");
        let mut content = String::with_capacity(100_000 * 40);
        for i in 0..100_000 {
            content.push_str(&format!("line {i:06} abcdefghijklmnopqrstuvwxyz0123\n"));
        }
        let f = write_file(&dir, "big.txt", &content);
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        let start = std::time::Instant::now();
        for i in 0..2000 {
            let lnum = (i * 47) % 100_000 + 1;
            e.do_cmdline(
                Some(format!("call setline({lnum}, 'changed {i}')")),
                false,
                false,
                false,
            );
        }
        let elapsed = start.elapsed();
        assert!(
            elapsed < std::time::Duration::from_secs(2),
            "2000 edits on 100k lines took {elapsed:?}"
        );
        assert_eq!(e.buf.swap.ml.as_ref().unwrap().line_count, 100_000);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swap_applies_several_edits_from_one_change() {
        let dir = temp_dir("multiedit");
        let f = write_file(&dir, "f.txt", "aa\nbb\ncc\n");
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        let before = e.buf.doc.text().clone();
        let edits = vec![(0..2, "AA"), (6..8, "CC")];
        e.buf.doc.apply_edits(&edits);
        let after = e.buf.doc.text().clone();
        let es = e.buf.doc.last_edits().to_vec();
        assert_eq!(es.len(), 2);
        let id = e.buf.id;
        e.swap_memline_edit(id, &before, &after, &es);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let sw = dir.join("f.txt.swp");
        let saved = dir.join("saved.swp");
        fs::copy(&sw, &saved).unwrap();
        let mut r = ed("");
        r.do_cmdline(
            Some(format!("recover! {}", saved.display())),
            false,
            false,
            false,
        );
        assert_eq!(
            r.buf.doc.text().slice(0..r.buf.doc.text().len()),
            "AA\nbb\nCC"
        );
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
        // Opening the swap file writes block 0 only (as `ml_open_file` does).
        assert_eq!(fs::read(&sw).unwrap().len(), PAGE);
        e.do_cmdline(Some("call setline(1, 'ALPHA')".into()), false, false, false);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let bytes = fs::read(&sw).unwrap();
        assert_eq!(bytes.len(), 3 * PAGE);
        assert_eq!(&bytes[PAGE..PAGE + 2], &0x7074u16.to_ne_bytes());
        assert_eq!(&bytes[2 * PAGE..2 * PAGE + 2], &0x6461u16.to_ne_bytes());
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
        for c in [
            "let g:seen = ''",
            "autocmd SwapExists * let g:seen = v:swapname",
            "autocmd SwapExists * let v:swapchoice = 'e'",
        ] {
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
        assert_eq!(
            e.swap_name(e.buf.id),
            format!("{}.swo", sw.to_string_lossy().trim_end_matches(".swp"))
        );
        assert!(sw.exists());
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn swapinfo_reads_neovim_fixture_and_rim_swap() {
        let dir = temp_dir("info");
        let fixture = dir.join("neovim.swp");
        fs::write(&fixture, include_bytes!("script/cases/swap_neovim.swp")).unwrap();
        let mut e = ed("");
        e.do_cmdline(
            Some(format!("let g:si = swapinfo('{}')", fixture.display())),
            false,
            false,
            false,
        );
        // The fixture was recorded from a temporary directory: compare only what does not depend on it.
        let d = match e.vars.borrow().get("si") {
            Some(Value::Dict(d)) => d.clone(),
            _ => panic!("no dict"),
        };
        let d = d.borrow();
        assert_eq!(
            d.get("version").map(Value::text),
            Some("VIM 8.1".to_string())
        );
        assert_eq!(d.get("dirty").map(Value::text), Some("0".to_string()));
        assert_eq!(
            d.get("fname")
                .map(Value::text)
                .map(|s| s.ends_with("/f.txt")),
            Some(true)
        );
        let _ = fs::remove_dir_all(&dir);
    }
    #[test]
    fn recover_line_equals_file_after_rim_multiblock_swap_recovery() {
        let dir = temp_dir("recovermb");
        let text: String = (1..=120)
            .map(|i| format!("line {i:04} {}\n", "x".repeat(1100)))
            .collect();
        let f = write_file(&dir, "big.txt", &text);
        let mut e = ed("");
        e.swap_enabled = true;
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.set_updatecount(200);
        e.do_cmdline(Some(format!("e {}", f.display())), false, false, false);
        e.do_cmdline(Some("call setline(1, 'FIRST')".into()), false, false, false);
        e.do_cmdline(Some("preserve".into()), false, false, false);
        let sw = dir.join("big.txt.swp");
        let saved = dir.join("saved.swp");
        fs::copy(&sw, &saved).unwrap();
        let mut r = ed("");
        r.global_opts.directory = dir.to_string_lossy().into_owned();
        r.do_cmdline(
            Some(format!("recover! {}", saved.display())),
            false,
            false,
            false,
        );
        assert_eq!(r.line_count(), 120);
        assert_eq!(r.buf.doc.text().slice(0..5), "FIRST");
        assert!(r.buf.modified);
        // Compare the recovered text with the original multi-block swap text (line 1 replaced by setline).
        let want = fs::read_to_string(&f).unwrap();
        let mut lines: Vec<&str> = want.trim_end_matches('\n').split('\n').collect();
        lines[0] = "FIRST";
        assert_eq!(
            r.buf.doc.text().slice(0..r.buf.doc.text().len()),
            lines.join("\n")
        );
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn recover_reads_neovim_swap_and_lists_recover_names() {
        let dir = temp_dir("recni");
        let f = write_file(&dir, "f.txt", "alpha\nbeta\ngamma\n");
        let sw = dir.join("f.txt.swp");
        fs::write(&sw, include_bytes!("script/cases/swap_neovim.swp")).unwrap();
        let mut e = ed("");
        e.global_opts.directory = dir.to_string_lossy().into_owned();
        e.do_cmdline(
            Some(format!("recover! {}", sw.display())),
            false,
            false,
            false,
        );
        assert_eq!(
            e.buf.doc.text().slice(0..16),
            "alpha\nbeta\ngamma",
            "msgs={:?}",
            e.msgs.text()
        );
        let mut e2 = ed("");
        e2.global_opts.directory = dir.to_string_lossy().into_owned();
        e2.do_cmdline(
            Some(format!("recover! {}", f.display())),
            false,
            false,
            false,
        );
        let t2 = e2.buf.doc.text();
        assert_eq!(
            t2.slice(0..t2.len()),
            "alpha\nbeta\ngamma",
            "msgs={:?} path={:?}",
            e2.msgs.text(),
            e2.buf.path
        );
        // The listing of `list_swaps` (0.13 `nvim -r`): no directory headings, `N. ` and the rows of `format_swap`.
        let sub = dir.join("d");
        fs::create_dir_all(&sub).unwrap();
        fs::write(
            sub.join("x.swp"),
            include_bytes!("script/cases/swap_neovim.swp"),
        )
        .unwrap();
        let empty = dir.join("e");
        fs::create_dir_all(&empty).unwrap();
        let mut l = ed("");
        l.global_opts.directory = format!("{},{}", sub.display(), empty.display());
        let text = l.recover_list_string();
        assert!(
            text.starts_with("Swap files found:\n1. x.swp\n             dated: "),
            "{text}"
        );
        assert!(text.contains("\n          modified: no\n"), "{text}");
        assert!(
            text.ends_with('\n') && !text.contains("In directory") && !text.contains("-- none --"),
            "{text}"
        );
        l.global_opts.directory = empty.display().to_string();
        assert_eq!(l.recover_list_string(), "Swap files found:\n   -- none --");
        let _ = fs::remove_dir_all(&dir);
    }
}
