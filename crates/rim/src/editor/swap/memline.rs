//! A port of Neovim's `memline.c`/`memfile.c` block tree for swap files: same split, merge, flush and
//! block-number rules, so the same sequence of line operations writes Neovim's bytes.

use std::collections::{HashMap, VecDeque};

pub(super) const PAGE: usize = 4096;
const HEADER: usize = 24;
const INDEX: usize = 4;
const PB_MAX: usize = 170;
const DATA_ID: u16 = 0x6461;
const PTR_ID: u16 = 0x7074;
const ML_EMPTY: u8 = 0x01;
const ML_APPEND_NEW: u32 = 1;
const ML_APPEND_MARK: u32 = 2;
const FIND: u8 = 0;
const INSERT: u8 = 1;
const DELETE: u8 = 2;
const FLUSH: u8 = 3;
pub(super) const MFS_ALL: u32 = 1;

#[inline]
fn u32_at(b: &[u8], o: usize) -> u32 {
    u32::from_ne_bytes(b[o..o + 4].try_into().unwrap())
}
#[inline]
fn set_u32(b: &mut [u8], o: usize, v: u32) {
    b[o..o + 4].copy_from_slice(&v.to_ne_bytes());
}
#[inline]
fn i64_at(b: &[u8], o: usize) -> i64 {
    i64::from_ne_bytes(b[o..o + 8].try_into().unwrap())
}
#[inline]
fn set_i64(b: &mut [u8], o: usize, v: i64) {
    b[o..o + 8].copy_from_slice(&v.to_ne_bytes());
}
#[inline]
fn id_of(b: &[u8]) -> u16 {
    u16::from_ne_bytes([b[0], b[1]])
}
#[inline]
fn pe_get(b: &[u8], i: usize) -> (i64, i32, i32, i32) {
    let at = 8 + i * 24;
    (
        i64::from_ne_bytes(b[at..at + 8].try_into().unwrap()),
        i32::from_ne_bytes(b[at + 8..at + 12].try_into().unwrap()),
        i32::from_ne_bytes(b[at + 12..at + 16].try_into().unwrap()),
        i32::from_ne_bytes(b[at + 16..at + 20].try_into().unwrap()),
    )
}
#[inline]
fn pe_set(b: &mut [u8], i: usize, e: (i64, i32, i32, i32)) {
    let at = 8 + i * 24;
    b[at..at + 8].copy_from_slice(&e.0.to_ne_bytes());
    b[at + 8..at + 12].copy_from_slice(&e.1.to_ne_bytes());
    b[at + 12..at + 16].copy_from_slice(&e.2.to_ne_bytes());
    b[at + 16..at + 20].copy_from_slice(&e.3.to_ne_bytes());
}
#[inline]
fn pe_update(b: &mut [u8], i: usize, bnum: i64, lc: i32, old: i32, pc: i32) {
    let prev = pe_get(b, i);
    let o = if old != 0 { old } else { prev.2 };
    pe_set(b, i, (bnum, lc, o, pc));
}

#[inline]
fn pb_count(b: &[u8]) -> usize {
    u16::from_ne_bytes([b[2], b[3]]) as usize
}
#[inline]
fn set_pb_count(b: &mut [u8], n: usize) {
    b[2..4].copy_from_slice(&(n as u16).to_ne_bytes());
}
#[inline]
fn pb_shift(b: &mut [u8], from: usize, to: usize, n: usize) {
    let s = 8 + from * 24;
    let d = 8 + to * 24;
    b.copy_within(s..s + n * 24, d);
}

struct Block {
    bnum: i64,
    data: Vec<u8>,
    pages: u32,
    dirty: bool,
    locked: bool,
}

#[derive(Clone, Copy)]
struct InfoPtr {
    bnum: i64,
    low: i32,
    high: i32,
    index: i32,
}

pub(in crate::editor) struct Memline {
    page: usize,
    keys: Vec<i64>,
    ids: HashMap<i64, usize>,
    blocks: Vec<Option<Block>>,
    free: VecDeque<(i64, u32)>,
    trans: HashMap<i64, i64>,
    blocknr_max: i64,
    blocknr_min: i64,
    neg_count: i64,
    infile_count: i64,
    dirty: bool,
    /// Blocks written by `mf_write` since the last flush: `(offset, bytes)` to put into the swap file.
    writes: Vec<(usize, Vec<u8>)>,
    pub line_count: i32,
    stack: Vec<InfoPtr>,
    locked: Option<usize>,
    locked_low: i32,
    locked_high: i32,
    locked_lineadd: i32,
    locked_dirty: bool,
    locked_pos: bool,
    ml_flags: u8,
    line_lnum: i32,
    /// `ML_LINE_DIRTY`: `line_ptr` is a changed line to write at the next flush (else `line_lnum` only names the
    /// line `ml_get` read last).
    line_dirty: bool,
    line_ptr: Vec<u8>,
    /// `ml_open_file` ran its `ml_upd_block0` before the lines were read (`check_need_swap` in `readfile`): the
    /// block-0 write that follows the read must not get block 0 again.
    block0_got: bool,
}

impl Memline {
    pub(super) fn new() -> Self {
        let mut m = Self {
            page: PAGE,
            keys: Vec::new(),
            ids: HashMap::new(),
            blocks: Vec::new(),
            free: VecDeque::new(),
            trans: HashMap::new(),
            blocknr_max: 0,
            blocknr_min: -1,
            neg_count: 0,
            infile_count: 0,
            dirty: false,
            writes: Vec::new(),
            line_count: 1,
            stack: Vec::new(),
            locked: None,
            locked_low: 0,
            locked_high: 0,
            locked_lineadd: 0,
            locked_dirty: false,
            locked_pos: false,
            ml_flags: ML_EMPTY,
            line_lnum: 0,
            line_dirty: false,
            line_ptr: Vec::new(),
            block0_got: false,
        };
        let b0 = m.mf_new(false, 1);
        m.blocks[b0].as_mut().unwrap().data[..2].copy_from_slice(b"b0");
        m.mf_put(b0, true, false);
        let root = m.mf_new(false, 1);
        {
            let b = m.blocks[root].as_mut().unwrap();
            b.data[..2].copy_from_slice(&PTR_ID.to_ne_bytes());
            set_pb_count(&mut b.data, 1);
            b.data[4..6].copy_from_slice(&(PB_MAX as u16).to_ne_bytes());
            pe_set(&mut b.data, 0, (2, 1, 1, 1));
        }
        m.mf_put(root, true, false);
        let dp = m.ml_new_data(false, 1);
        {
            let b = m.blocks[dp].as_mut().unwrap();
            let total = PAGE as u32;
            set_u32(&mut b.data, 4, total - HEADER as u32 - 1 - INDEX as u32);
            set_u32(&mut b.data, 8, total - 1);
            set_u32(&mut b.data, 12, total);
            set_i64(&mut b.data, 16, 1);
            set_u32(&mut b.data, 24, total - 1);
        }
        m
    }

    fn mf_new(&mut self, negative: bool, page_count: u32) -> usize {
        let bnum = if !negative && self.free.front().is_some_and(|f| f.1 >= page_count) {
            let f = self.free.front_mut().unwrap();
            let b = f.0;
            if f.1 > page_count {
                f.0 += page_count as i64;
                f.1 -= page_count;
            } else {
                self.free.pop_front();
            }
            b
        } else if negative {
            let b = self.blocknr_min;
            self.blocknr_min -= 1;
            self.neg_count += 1;
            b
        } else {
            let b = self.blocknr_max;
            self.blocknr_max += page_count as i64;
            b
        };
        let id = self.blocks.len();
        self.blocks.push(Some(Block {
            bnum,
            data: vec![0u8; self.page * page_count as usize],
            pages: page_count,
            dirty: true,
            locked: true,
        }));
        self.dirty = true;
        self.keys.push(bnum);
        self.ids.insert(bnum, id);
        id
    }

    fn ml_new_data(&mut self, negative: bool, page_count: u32) -> usize {
        let id = self.mf_new(negative, page_count);
        let total = self.page as u32 * page_count;
        let b = self.blocks[id].as_mut().unwrap();
        b.data[..2].copy_from_slice(&DATA_ID.to_ne_bytes());
        set_u32(&mut b.data, 4, total - HEADER as u32);
        set_u32(&mut b.data, 8, total);
        set_u32(&mut b.data, 12, total);
        set_i64(&mut b.data, 16, 0);
        id
    }

    fn ml_new_ptr(&mut self) -> usize {
        let id = self.mf_new(false, 1);
        let b = self.blocks[id].as_mut().unwrap();
        b.data[..2].copy_from_slice(&PTR_ID.to_ne_bytes());
        b.data[4..6].copy_from_slice(&(PB_MAX as u16).to_ne_bytes());
        id
    }

    fn bnum(&self, id: usize) -> i64 {
        self.blocks[id].as_ref().unwrap().bnum
    }

    fn mf_get(&mut self, nr: i64, _page_count: u32) -> Option<usize> {
        if nr >= self.blocknr_max || nr <= self.blocknr_min {
            return None;
        }
        let id = if let Some(&id) = self.ids.get(&nr) {
            if let Some(pos) = self.keys.iter().position(|&k| k == nr) {
                self.keys.swap_remove(pos);
            }
            self.keys.push(nr);
            id
        } else {
            // The mirror never evicts a block, so a block not cached is not one of its tree.
            return None;
        };
        self.blocks[id].as_mut().unwrap().locked = true;
        Some(id)
    }

    fn mf_put(&mut self, id: usize, dirty: bool, infile: bool) {
        if let Some(b) = self.blocks[id].as_mut() {
            b.locked = false;
            if dirty {
                b.dirty = true;
                self.dirty = true;
            }
        }
        if infile {
            self.mf_trans_add(id);
        }
    }

    fn mf_free(&mut self, id: usize) {
        let Some(b) = self.blocks[id].take() else {
            return;
        };
        self.ids.remove(&b.bnum);
        if let Some(pos) = self.keys.iter().position(|&k| k == b.bnum) {
            self.keys.swap_remove(pos);
        }
        if b.bnum < 0 {
            self.neg_count -= 1;
        } else {
            self.free.push_front((b.bnum, b.pages));
        }
    }

    fn mf_trans_add(&mut self, id: usize) {
        let old = self.bnum(id);
        if old >= 0 {
            return;
        }
        let pages = self.blocks[id].as_ref().unwrap().pages;
        let new_bnum = if self.free.front().is_some_and(|f| f.1 >= pages) {
            let f = self.free.front_mut().unwrap();
            let b = f.0;
            if f.1 > pages {
                f.0 += pages as i64;
                f.1 -= pages;
            } else {
                self.free.pop_front();
            }
            b
        } else {
            let b = self.blocknr_max;
            self.blocknr_max += pages as i64;
            b
        };
        if let Some(pos) = self.keys.iter().position(|&k| k == old) {
            self.keys.swap_remove(pos);
        }
        self.ids.remove(&old);
        self.blocks[id].as_mut().unwrap().bnum = new_bnum;
        self.keys.push(new_bnum);
        self.ids.insert(new_bnum, id);
        self.trans.insert(old, new_bnum);
    }

    fn mf_trans_del(&mut self, old: i64) -> i64 {
        if let Some(n) = self.trans.remove(&old) {
            self.neg_count -= 1;
            n
        } else {
            old
        }
    }

    fn mf_write(&mut self, id: usize) {
        if self.bnum(id) < 0 {
            self.mf_trans_add(id);
        }
        loop {
            let bnum = self.bnum(id);
            let (nr, written) = if bnum > self.infile_count {
                (self.infile_count, self.ids.get(&self.infile_count).copied())
            } else {
                (bnum, Some(id))
            };
            let pages = written.map_or(1, |i| self.blocks[i].as_ref().unwrap().pages);
            let size = self.page * pages as usize;
            let off = nr as usize * self.page;
            let data = if let Some(i) = written {
                self.blocks[i].as_ref().unwrap().data.clone()
            } else {
                let b = self.blocks[id].as_ref().unwrap();
                b.data[..self.page.min(b.data.len())].to_vec()
            };
            let n = size.min(data.len());
            self.writes.push((off, data[..n].to_vec()));
            if let Some(i) = written {
                self.blocks[i].as_mut().unwrap().dirty = false;
            }
            if nr + pages as i64 > self.infile_count {
                self.infile_count = nr + pages as i64;
            }
            if nr == bnum {
                break;
            }
        }
    }

    fn mf_sync(&mut self, flags: u32) {
        let mut i = 0usize;
        while i < self.keys.len() {
            let Some(&id) = self.ids.get(&self.keys[i]) else {
                i += 1;
                continue;
            };
            let b = self.blocks[id].as_ref().unwrap();
            let bnum = b.bnum;
            let write = ((flags & MFS_ALL != 0) || bnum >= 0) && b.dirty;
            if write {
                self.mf_write(id);
            }
            i += 1;
        }
        self.dirty = false;
    }

    fn ml_add_stack(&mut self) -> usize {
        self.stack.push(InfoPtr {
            bnum: 0,
            low: 0,
            high: 0,
            index: -1,
        });
        self.stack.len() - 1
    }

    fn ml_lineadd(&mut self, count: i32) {
        for si in (0..self.stack.len()).rev() {
            let ip = self.stack[si];
            let Some(hp) = self.mf_get(ip.bnum, 1) else {
                break;
            };
            let good = id_of(&self.blocks[hp].as_ref().unwrap().data) == PTR_ID;
            if !good {
                self.mf_put(hp, false, false);
                break;
            }
            {
                let b = self.blocks[hp].as_mut().unwrap();
                let idx = ip.index as usize;
                let at = 8 + idx * 24 + 8;
                let lc = i32::from_ne_bytes(b.data[at..at + 4].try_into().unwrap());
                b.data[at..at + 4].copy_from_slice(&(lc + count).to_ne_bytes());
            }
            self.stack[si].high += count;
            self.mf_put(hp, true, false);
        }
    }

    fn find_error(&mut self, action: u8) -> Option<usize> {
        if action == DELETE {
            self.ml_lineadd(1);
        } else if action == INSERT {
            self.ml_lineadd(-1);
        }
        self.stack.clear();
        None
    }

    fn ml_find_line(&mut self, lnum: i32, action: u8) -> Option<usize> {
        if let Some(lid) = self.locked {
            if action != FLUSH && self.locked_low <= lnum && self.locked_high >= lnum {
                if action == INSERT {
                    self.locked_lineadd += 1;
                    self.locked_high += 1;
                } else if action == DELETE {
                    self.locked_lineadd -= 1;
                    self.locked_high -= 1;
                }
                return Some(lid);
            }
            self.mf_put(lid, self.locked_dirty, self.locked_pos);
            self.locked = None;
            if self.locked_lineadd != 0 {
                let c = self.locked_lineadd;
                self.ml_lineadd(c);
            }
            self.locked_lineadd = 0;
        }
        if action == FLUSH {
            return None;
        }
        let (mut bnum, mut page_count, mut low, mut high) = (1i64, 1u32, 1i32, self.line_count);
        if action == FIND {
            let mut found = false;
            for top in (0..self.stack.len()).rev() {
                let ip = self.stack[top];
                if ip.low <= lnum && ip.high >= lnum {
                    bnum = ip.bnum;
                    low = ip.low;
                    high = ip.high;
                    self.stack.truncate(top);
                    found = true;
                    break;
                }
            }
            if !found {
                self.stack.clear();
            }
        } else {
            self.stack.clear();
        }
        loop {
            let Some(hp) = self.mf_get(bnum, page_count) else {
                return self.find_error(action);
            };
            if action == INSERT {
                high += 1;
            } else if action == DELETE {
                high -= 1;
            }
            let id = id_of(&self.blocks[hp].as_ref().unwrap().data);
            if id == DATA_ID {
                self.locked = Some(hp);
                self.locked_low = low;
                self.locked_high = high;
                self.locked_lineadd = 0;
                self.locked_dirty = false;
                self.locked_pos = false;
                return Some(hp);
            }
            if id != PTR_ID {
                self.mf_put(hp, false, false);
                return self.find_error(action);
            }
            let top = self.ml_add_stack();
            self.stack[top] = InfoPtr {
                bnum,
                low,
                high,
                index: -1,
            };
            let count = pb_count(&self.blocks[hp].as_ref().unwrap().data);
            let mut dirty = false;
            let mut found = false;
            for i in 0..count {
                let e = pe_get(&self.blocks[hp].as_ref().unwrap().data, i);
                low += e.1;
                if low > lnum {
                    let mut nb = e.0;
                    high = low - 1;
                    low -= e.1;
                    if nb < 0 {
                        let nb2 = self.mf_trans_del(nb);
                        if nb != nb2 {
                            nb = nb2;
                            let mut ee = e;
                            ee.0 = nb;
                            pe_set(&mut self.blocks[hp].as_mut().unwrap().data, i, ee);
                            dirty = true;
                        }
                    }
                    bnum = nb;
                    page_count = e.3.max(1) as u32;
                    self.stack[top].index = i as i32;
                    found = true;
                    break;
                }
            }
            if !found {
                self.mf_put(hp, false, false);
                return self.find_error(action);
            }
            if action == DELETE || action == INSERT {
                let e = {
                    let b = self.blocks[hp].as_ref().unwrap();
                    pe_get(&b.data, self.stack[top].index as usize)
                };
                let mut e2 = e;
                e2.1 += if action == DELETE { -1 } else { 1 };
                pe_set(
                    &mut self.blocks[hp].as_mut().unwrap().data,
                    self.stack[top].index as usize,
                    e2,
                );
                dirty = true;
            }
            self.mf_put(hp, dirty, false);
        }
    }

    fn ml_flush_line(&mut self) {
        if self.line_lnum == 0 {
            return;
        }
        if !self.line_dirty {
            self.line_lnum = 0;
            return;
        }
        self.line_dirty = false;
        let lnum = self.line_lnum;
        let new_line = std::mem::take(&mut self.line_ptr);
        let new_len = new_line.len();
        if let Some(hp) = self.ml_find_line(lnum, FIND) {
            let idx = (lnum - self.locked_low) as usize;
            let b = self.blocks[hp].as_ref().unwrap();
            let start = (u32_at(&b.data, HEADER + idx * INDEX) & 0x7fff_ffff) as usize;
            let old_len = if idx == 0 {
                u32_at(&b.data, 12) as usize - start
            } else {
                (u32_at(&b.data, HEADER + (idx - 1) * INDEX) & 0x7fff_ffff) as usize - start
            };
            let extra = new_len as i64 - old_len as i64;
            let free = self.db_free(hp) as i64;
            if free >= extra {
                let count = (self.locked_high - self.locked_low + 1) as usize;
                let b = self.blocks[hp].as_mut().unwrap();
                let ts = u32_at(&b.data, 8) as usize;
                if extra != 0 && idx < count - 1 {
                    let src_len = start - ts;
                    if src_len > 0 {
                        let dst = (ts as i64 - extra) as usize;
                        b.data.copy_within(ts..ts + src_len, dst);
                    }
                    for i in idx + 1..count {
                        let o = HEADER + i * INDEX;
                        let v = u32_at(&b.data, o);
                        set_u32(&mut b.data, o, (v as i64 - extra) as u32);
                    }
                }
                let o = HEADER + idx * INDEX;
                let v = u32_at(&b.data, o);
                set_u32(&mut b.data, o, (v as i64 - extra) as u32);
                set_u32(&mut b.data, 4, (free - extra) as u32);
                set_u32(&mut b.data, 8, (ts as i64 - extra) as u32);
                let dest = (start as i64 - extra) as usize;
                b.data[dest..dest + new_len].copy_from_slice(&new_line);
                self.locked_dirty = true;
                self.locked_pos = true;
            } else {
                let mark = u32_at(
                    &self.blocks[hp].as_ref().unwrap().data,
                    HEADER + idx * INDEX,
                ) & 0x8000_0000
                    != 0;
                // `new_line` ends with its NUL, which `ml_append_int` adds again.
                self.ml_append_int(
                    lnum,
                    &new_line[..new_len - 1],
                    if mark { ML_APPEND_MARK } else { 0 },
                );
                self.ml_delete_int(lnum, 0);
            }
        }
        self.line_lnum = 0;
    }

    fn db_free(&self, id: usize) -> u32 {
        u32_at(&self.blocks[id].as_ref().unwrap().data, 4)
    }

    fn ml_append_flush(&mut self, lnum: i32, line: &[u8], flags: u32) {
        if lnum > self.line_count {
            return;
        }
        if self.line_lnum != 0 {
            self.ml_flush_line();
        }
        self.ml_append_int(lnum, line, flags);
    }

    fn ml_append_int(&mut self, lnum: i32, line: &[u8], flags: u32) {
        if lnum > self.line_count {
            return;
        }
        let page_size = self.page as i64;
        let len = (line.len() + 1) as i64;
        let mut space_needed = len + INDEX as i64;
        let Some(mut hp) = self.ml_find_line(if lnum == 0 { 1 } else { lnum }, INSERT) else {
            return;
        };
        self.ml_flags &= !ML_EMPTY;
        let mut db_idx: i32 = if lnum == 0 {
            -1
        } else {
            lnum - self.locked_low
        };
        let mut line_count = self.locked_high - self.locked_low;
        if (self.db_free(hp) as i64) < space_needed
            && db_idx == line_count - 1
            && lnum < self.line_count
        {
            self.locked_lineadd -= 1;
            self.locked_high -= 1;
            let Some(h2) = self.ml_find_line(lnum + 1, INSERT) else {
                return;
            };
            hp = h2;
            db_idx = -1;
            line_count = self.locked_high - self.locked_low;
        }
        self.line_count += 1;
        if self.db_free(hp) as i64 >= space_needed {
            let b = self.blocks[hp].as_mut().unwrap();
            let ts = u32_at(&b.data, 8);
            let ts2 = (ts as i64 - len) as u32;
            let free0 = u32_at(&b.data, 4) as i64;
            let lc0 = i64_at(&b.data, 16);
            set_u32(&mut b.data, 8, ts2);
            set_u32(&mut b.data, 4, (free0 - space_needed) as u32);
            set_i64(&mut b.data, 16, lc0 + 1);
            let ts2u = ts2 as usize;
            if line_count > db_idx + 1 {
                let offset = if db_idx < 0 {
                    u32_at(&b.data, 12) as usize
                } else {
                    (u32_at(&b.data, HEADER + db_idx as usize * INDEX) & 0x7fff_ffff) as usize
                };
                let move_len = offset - (ts2u + len as usize);
                if move_len > 0 {
                    b.data.copy_within(ts2u + len as usize..offset, ts2u);
                }
                for i in (((db_idx + 1) as usize)..line_count as usize).rev() {
                    let v = u32_at(&b.data, HEADER + i * INDEX);
                    set_u32(
                        &mut b.data,
                        HEADER + (i + 1) * INDEX,
                        (v as i64 - len) as u32,
                    );
                }
                set_u32(
                    &mut b.data,
                    HEADER + ((db_idx + 1) as usize) * INDEX,
                    (offset as i64 - len) as u32,
                );
            } else {
                set_u32(&mut b.data, HEADER + ((db_idx + 1) as usize) * INDEX, ts2);
            }
            if flags & ML_APPEND_MARK != 0 {
                let at = HEADER + ((db_idx + 1) as usize) * INDEX;
                let v = u32_at(&b.data, at);
                set_u32(&mut b.data, at, v | 0x8000_0000);
            }
            let dst =
                (u32_at(&b.data, HEADER + ((db_idx + 1) as usize) * INDEX) & 0x7fff_ffff) as usize;
            b.data[dst..dst + line.len()].copy_from_slice(line);
            b.data[dst + line.len()] = 0;
            self.locked_dirty = true;
            if flags & ML_APPEND_NEW == 0 {
                self.locked_pos = true;
            }
            return;
        }
        // Split.
        let (lines_moved, data_moved, total_moved, in_left) = if db_idx < 0 {
            (0, 0i64, 0i64, true)
        } else {
            let lm = line_count - db_idx - 1;
            if lm == 0 {
                (0, 0, 0, false)
            } else {
                let b = self.blocks[hp].as_ref().unwrap();
                let ts = u32_at(&b.data, 8) as i64;
                let idxprev =
                    (u32_at(&b.data, HEADER + db_idx as usize * INDEX) & 0x7fff_ffff) as i64;
                let dm = idxprev - ts;
                let tm = dm + lm as i64 * INDEX as i64;
                let free = u32_at(&b.data, 4) as i64;
                if free + tm >= space_needed {
                    (lm, dm, tm, true)
                } else {
                    (lm, dm, tm, false)
                }
            }
        };
        if in_left && db_idx >= 0 && lines_moved > 0 {
            space_needed = total_moved;
        }
        if !in_left && lines_moved > 0 {
            space_needed += total_moved;
        }
        let pages = (((space_needed + HEADER as i64) + page_size - 1) / page_size).max(1) as u32;
        let hp_new = self.ml_new_data(flags & ML_APPEND_NEW != 0, pages);
        let (hp_left, hp_right, mut lc_left, mut lc_right) = if db_idx < 0 {
            (hp_new, hp, 0i32, line_count)
        } else {
            (hp, hp_new, line_count, 0i32)
        };
        let mut bnum_left = self.bnum(hp_left);
        let mut bnum_right = self.bnum(hp_right);
        let mut pc_left = self.blocks[hp_left].as_ref().unwrap().pages;
        let mut pc_right = self.blocks[hp_right].as_ref().unwrap().pages;
        if !in_left {
            let b = self.blocks[hp_right].as_mut().unwrap();
            let ts = u32_at(&b.data, 8);
            let ts2 = (ts as i64 - len) as u32;
            let free0 = u32_at(&b.data, 4) as i64;
            set_u32(&mut b.data, 8, ts2);
            set_u32(&mut b.data, 4, (free0 - len - INDEX as i64) as u32);
            set_u32(&mut b.data, HEADER, ts2);
            b.data[ts2 as usize..ts2 as usize + line.len()].copy_from_slice(line);
            b.data[ts2 as usize + line.len()] = 0;
            lc_right += 1;
        }
        if lines_moved > 0 {
            let ts_left = u32_at(&self.blocks[hp_left].as_ref().unwrap().data, 8) as usize;
            let ts_right = u32_at(&self.blocks[hp_right].as_ref().unwrap().data, 8) as usize;
            let r_ts = ts_right - data_moved as usize;
            let moved_text = self.blocks[hp_left].as_ref().unwrap().data
                [ts_left..ts_left + data_moved as usize]
                .to_vec();
            let lf = u32_at(&self.blocks[hp_left].as_ref().unwrap().data, 4) as i64;
            let rf = u32_at(&self.blocks[hp_right].as_ref().unwrap().data, 4) as i64;
            let offset = r_ts as i64 - ts_left as i64;
            let mut npairs = Vec::new();
            for from in db_idx as usize + 1..lc_left as usize {
                let v = u32_at(
                    &self.blocks[hp_left].as_ref().unwrap().data,
                    HEADER + from * INDEX,
                );
                npairs.push((from, v));
            }
            {
                let r = self.blocks[hp_right].as_mut().unwrap();
                r.data[r_ts..r_ts + moved_text.len()].copy_from_slice(&moved_text);
                set_u32(&mut r.data, 8, r_ts as u32);
                set_u32(&mut r.data, 4, (rf - total_moved) as u32);
                for (k, (_, v)) in npairs.into_iter().enumerate() {
                    let to = lc_right as usize + k;
                    set_u32(&mut r.data, HEADER + to * INDEX, (v as i64 + offset) as u32);
                }
            }
            {
                let l = self.blocks[hp_left].as_mut().unwrap();
                set_u32(&mut l.data, 8, (ts_left as i64 + data_moved) as u32);
                set_u32(&mut l.data, 4, (lf + total_moved) as u32);
            }
            lc_right += lines_moved;
            lc_left -= lines_moved;
        }
        if in_left {
            let b = self.blocks[hp_left].as_mut().unwrap();
            let ts = u32_at(&b.data, 8);
            let ts2 = (ts as i64 - len) as u32;
            let free0 = u32_at(&b.data, 4) as i64;
            set_u32(&mut b.data, 8, ts2);
            set_u32(&mut b.data, 4, (free0 - len - INDEX as i64) as u32);
            let at = HEADER + lc_left as usize * INDEX;
            set_u32(&mut b.data, at, ts2);
            if flags & ML_APPEND_MARK != 0 {
                let v = u32_at(&b.data, at);
                set_u32(&mut b.data, at, v | 0x8000_0000);
            }
            b.data[ts2 as usize..ts2 as usize + line.len()].copy_from_slice(line);
            b.data[ts2 as usize + line.len()] = 0;
            lc_left += 1;
        }
        let (mut lnum_left, mut lnum_right): (i32, i32) = if db_idx < 0 {
            (lnum + 1, 0)
        } else {
            (0, if in_left { lnum + 2 } else { lnum + 1 })
        };
        set_i64(
            &mut self.blocks[hp_left].as_mut().unwrap().data,
            16,
            lc_left as i64,
        );
        set_i64(
            &mut self.blocks[hp_right].as_mut().unwrap().data,
            16,
            lc_right as i64,
        );
        if lines_moved > 0 || in_left {
            self.locked_dirty = true;
        }
        if flags & ML_APPEND_NEW == 0 && db_idx >= 0 && in_left {
            self.locked_pos = true;
        }
        self.mf_put(hp_new, true, false);
        let lineadd = self.locked_lineadd;
        self.locked_lineadd = 0;
        self.ml_find_line(0, FLUSH);
        let mut stack_idx = self.stack.len() as i64 - 1;
        while stack_idx >= 0 {
            let ip = self.stack[stack_idx as usize];
            let pb_idx = ip.index as usize;
            let Some(mut hp_s) = self.mf_get(ip.bnum, 1) else {
                return;
            };
            let count = pb_count(&self.blocks[hp_s].as_ref().unwrap().data);
            if count < PB_MAX {
                {
                    let b = self.blocks[hp_s].as_mut().unwrap();
                    if pb_idx + 1 < count {
                        pb_shift(&mut b.data, pb_idx + 1, pb_idx + 2, count - pb_idx - 1);
                    }
                    set_pb_count(&mut b.data, count + 1);
                    pe_update(
                        &mut b.data,
                        pb_idx,
                        bnum_left,
                        lc_left,
                        lnum_left,
                        pc_left as i32,
                    );
                    pe_update(
                        &mut b.data,
                        pb_idx + 1,
                        bnum_right,
                        lc_right,
                        lnum_right,
                        pc_right as i32,
                    );
                }
                self.mf_put(hp_s, true, false);
                self.stack.truncate(stack_idx as usize + 1);
                if lineadd != 0 {
                    self.stack.pop();
                    self.ml_lineadd(lineadd);
                    if let Some(last) = self.stack.last_mut() {
                        last.high += lineadd;
                    }
                }
                return;
            }
            // Pointer block full: split it (taking block 1 to another level).
            let pp_new = if self.bnum(hp_s) == 1 {
                let full = self.ml_new_ptr();
                let old = self.blocks[hp_s].as_ref().unwrap().data.clone();
                self.blocks[full]
                    .as_mut()
                    .unwrap()
                    .data
                    .copy_from_slice(&old);
                let full_bnum = self.bnum(full);
                let lc = self.line_count;
                {
                    let b = self.blocks[hp_s].as_mut().unwrap();
                    set_pb_count(&mut b.data, 1);
                    pe_set(&mut b.data, 0, (full_bnum, lc, 1, 1));
                }
                self.mf_put(hp_s, true, false);
                hp_s = full;
                self.stack[stack_idx as usize].index = 0;
                stack_idx += 1;
                self.ml_new_ptr()
            } else {
                self.ml_new_ptr()
            };
            let count = pb_count(&self.blocks[hp_s].as_ref().unwrap().data);
            let moved = count - pb_idx - 1;
            if moved > 0 {
                {
                    let b = self.blocks[hp_s].as_ref().unwrap();
                    let src = b.data[8 + (pb_idx + 1) * 24..8 + count * 24].to_vec();
                    let nb = self.blocks[pp_new].as_mut().unwrap();
                    nb.data[8..8 + src.len()].copy_from_slice(&src);
                    set_pb_count(&mut nb.data, moved);
                }
                let b = self.blocks[hp_s].as_mut().unwrap();
                set_pb_count(&mut b.data, count - (moved - 1));
                pe_update(
                    &mut b.data,
                    pb_idx + 1,
                    bnum_right,
                    lc_right,
                    lnum_right,
                    pc_right as i32,
                );
            } else {
                let nb = self.blocks[pp_new].as_mut().unwrap();
                set_pb_count(&mut nb.data, 1);
                pe_update(
                    &mut nb.data,
                    0,
                    bnum_right,
                    lc_right,
                    lnum_right,
                    pc_right as i32,
                );
            }
            pe_update(
                &mut self.blocks[hp_s].as_mut().unwrap().data,
                pb_idx,
                bnum_left,
                lc_left,
                lnum_left,
                pc_left as i32,
            );
            let nc_left = pb_count(&self.blocks[hp_s].as_ref().unwrap().data);
            let nc_right = pb_count(&self.blocks[pp_new].as_ref().unwrap().data);
            let mut sl = 0i32;
            for i in 0..nc_left {
                sl += pe_get(&self.blocks[hp_s].as_ref().unwrap().data, i).1;
            }
            let mut sr = 0i32;
            for i in 0..nc_right {
                sr += pe_get(&self.blocks[pp_new].as_ref().unwrap().data, i).1;
            }
            lc_left = sl;
            lc_right = sr;
            bnum_left = self.bnum(hp_s);
            bnum_right = self.bnum(pp_new);
            lnum_left = 0;
            lnum_right = 0;
            pc_left = 1;
            pc_right = 1;
            self.mf_put(hp_s, true, false);
            self.mf_put(pp_new, true, false);
            stack_idx -= 1;
        }
    }

    fn ml_delete_int(&mut self, lnum: i32, _flags: u32) {
        if self.line_count == 1 {
            self.ml_replace(1, b"");
            self.ml_flags |= ML_EMPTY;
            return;
        }
        let Some(hp) = self.ml_find_line(lnum, DELETE) else {
            return;
        };
        let count = self.locked_high - self.locked_low + 2;
        let idx = (lnum - self.locked_low) as usize;
        self.line_count -= 1;
        let (line_start, line_size) = {
            let b = self.blocks[hp].as_ref().unwrap();
            let ls = (u32_at(&b.data, HEADER + idx * INDEX) & 0x7fff_ffff) as usize;
            let size = if idx == 0 {
                u32_at(&b.data, 12) as usize - ls
            } else {
                (u32_at(&b.data, HEADER + (idx - 1) * INDEX) & 0x7fff_ffff) as usize - ls
            };
            (ls, size)
        };
        if count == 1 {
            self.mf_free(hp);
            self.locked = None;
            let stack = self.stack.clone();
            for stack_idx in (0..stack.len()).rev() {
                self.stack.clear();
                let ip = stack[stack_idx];
                let Some(ph) = self.mf_get(ip.bnum, 1) else {
                    return;
                };
                if id_of(&self.blocks[ph].as_ref().unwrap().data) != PTR_ID {
                    self.mf_put(ph, false, false);
                    return;
                }
                let pc = pb_count(&self.blocks[ph].as_ref().unwrap().data);
                let newc = pc - 1;
                if newc == 0 {
                    self.mf_free(ph);
                } else {
                    {
                        let b = self.blocks[ph].as_mut().unwrap();
                        if newc != ip.index as usize {
                            pb_shift(
                                &mut b.data,
                                ip.index as usize + 1,
                                ip.index as usize,
                                newc - ip.index as usize,
                            );
                        }
                        set_pb_count(&mut b.data, newc);
                    }
                    self.mf_put(ph, true, false);
                    self.stack = stack[..stack_idx].to_vec();
                    if self.locked_lineadd != 0 {
                        let c = self.locked_lineadd;
                        self.ml_lineadd(c);
                        if let Some(last) = self.stack.last_mut() {
                            last.high += c;
                        }
                    }
                    break;
                }
            }
            return;
        }
        let b = self.blocks[hp].as_mut().unwrap();
        let ts = u32_at(&b.data, 8) as usize;
        let move_len = line_start - ts;
        if move_len > 0 {
            b.data.copy_within(ts..ts + move_len, ts + line_size);
        }
        for i in idx..count as usize - 1 {
            let v = u32_at(&b.data, HEADER + (i + 1) * INDEX);
            set_u32(
                &mut b.data,
                HEADER + i * INDEX,
                (v as i64 + line_size as i64) as u32,
            );
        }
        let new_free = u32_at(&b.data, 4) + line_size as u32 + INDEX as u32;
        let new_lc = i64_at(&b.data, 16) - 1;
        set_u32(&mut b.data, 4, new_free);
        set_u32(&mut b.data, 8, (ts + line_size) as u32);
        set_i64(&mut b.data, 16, new_lc);
        self.locked_dirty = true;
        self.locked_pos = true;
    }

    fn ml_replace(&mut self, lnum: i32, line: &[u8]) {
        if self.line_lnum != lnum {
            self.ml_flush_line();
        }
        self.line_ptr = line.to_vec();
        self.line_ptr.push(0);
        self.line_lnum = lnum;
        self.line_dirty = true;
        self.ml_flags = (self.ml_flags | 0x02) & !ML_EMPTY;
    }

    pub(super) fn read_file(&mut self, lines: &[&str], had_bytes: bool) {
        if !had_bytes {
            return;
        }
        for (i, l) in lines.iter().enumerate() {
            self.ml_append_flush(i as i32, l.as_bytes(), ML_APPEND_NEW);
        }
        if self.line_count > 1 && self.ml_flags & ML_EMPTY == 0 {
            self.ml_delete_int(self.line_count, 0);
        }
    }

    /// `ml_get`: reading a line moves the blocks of its path to the end of the memfile's hash order. Only the fixture tests replay
    /// reads: the editor's mirror sees edits.
    #[cfg(test)]
    pub(super) fn get(&mut self, lnum: i32) {
        // Line 0 reads line 1.
        let lnum = lnum.max(1);
        if lnum > self.line_count || self.line_lnum == lnum {
            return;
        }
        self.ml_flush_line();
        if self.ml_find_line(lnum, FIND).is_some() {
            self.line_lnum = lnum;
        }
    }

    /// `ml_find_line_or_offset` (`line2byte()`, the byte counts of buffer updates): a lookup that leaves no line
    /// buffered.
    #[cfg(test)]
    pub(super) fn find(&mut self, lnum: i32) {
        self.ml_flush_line();
        if lnum >= 1 && lnum <= self.line_count {
            self.ml_find_line(lnum, FIND);
        }
    }

    pub(super) fn replace_line(&mut self, lnum: i32, line: &str) {
        self.ml_replace(lnum, line.as_bytes());
    }

    pub(super) fn append_line(&mut self, lnum: i32, line: &str) {
        self.ml_append_flush(lnum, line.as_bytes(), 0);
    }

    pub(super) fn delete_line(&mut self, lnum: i32) {
        self.ml_flush_line();
        if lnum >= 1 && lnum <= self.line_count {
            self.ml_delete_int(lnum, 0);
        }
    }

    pub(super) fn sync_all(&mut self) {
        self.ml_flush_line();
        self.ml_find_line(0, FLUSH);
        if self.dirty {
            self.mf_sync(0);
        }
    }

    pub(super) fn preserve(&mut self) -> bool {
        self.ml_flush_line();
        self.ml_find_line(0, FLUSH);
        let mut ok = true;
        self.mf_sync(MFS_ALL);
        // The stack is invalid after `mf_sync(.., MFS_ALL)`.
        self.stack.clear();
        if self.neg_count > 0 {
            let mut lnum = 1i32;
            while self.neg_count > 0 && lnum <= self.line_count {
                if self.ml_find_line(lnum, FIND).is_none() {
                    ok = false;
                    break;
                }
                lnum = self.locked_high + 1;
            }
            self.ml_find_line(0, FLUSH);
            self.mf_sync(MFS_ALL);
            self.stack.clear();
        }
        let _ = &mut ok;
        true
    }

    /// `ml_open_file` before `readfile` reads the lines: its `ml_upd_block0` gets block 0 first.
    pub(super) fn open_before_read(&mut self) {
        if let Some(id) = self.mf_get(0, 1) {
            self.mf_put(id, true, false);
            self.block0_got = true;
        }
    }

    /// `ml_upd_block0`: gets block 0 (moving it in the hash order), then writes it.
    pub(super) fn upd_block0(&mut self, zero: &[u8; 1024]) {
        if !std::mem::take(&mut self.block0_got)
            && let Some(id) = self.mf_get(0, 1)
        {
            self.mf_put(id, true, false);
        }
        self.set_block0(zero);
    }

    /// `ml_setflags`: block 0 changed in place (no `mf_get`) and written.
    pub(super) fn set_block0(&mut self, zero: &[u8; 1024]) {
        if let Some(&id) = self.ids.get(&0) {
            {
                let b = self.blocks[id].as_mut().unwrap();
                let n = zero.len().min(b.data.len());
                b.data[..n].copy_from_slice(&zero[..n]);
                b.dirty = true;
            }
            self.dirty = true;
            self.mf_write(id);
        }
    }

    /// The swap file bytes written since the last call (offsets into the file).
    pub(super) fn take_writes(&mut self) -> Vec<(usize, Vec<u8>)> {
        std::mem::take(&mut self.writes)
    }

    /// Test helper: the file image from the pending writes (starting from an empty file).
    #[cfg(test)]
    pub(super) fn bytes(&mut self) -> Vec<u8> {
        let mut out = Vec::new();
        for (off, data) in self.take_writes() {
            if out.len() < off + data.len() {
                out.resize(off + data.len(), 0);
            }
            out[off..off + data.len()].copy_from_slice(&data);
        }
        out
    }
}
