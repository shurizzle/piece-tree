//! Neovim's hashtable (`hashtab.c`): the slot order its listings walk. Shared by the function table and the scopes of variables.

use super::value::RcStr;

/// `HT_INIT_SIZE`: the size of a new hashtable.
pub(in crate::editor) const HT_INIT_SIZE: usize = 16;
/// `PERTURB_SHIFT`.
const PERTURB_SHIFT: u32 = 5;
// SAFETY: the keys are `RcStr`, which owns no `Gc`; nothing to visit.
unsafe impl<V: dumpster::Visitor> dumpster::TraceWith<V> for HashTab {
    fn accept(&self, _: &mut V) -> Result<(), ()> {
        Ok(())
    }
}

/// A slot of Neovim's hashtable: `hi_key` NULL, `HI_KEY_REMOVED`, or the key.
#[derive(Clone)]
enum Slot {
    Empty,
    Removed,
    Key(RcStr),
}

/// `hash_hash` of `hashtab.c`: the bytes of the key, wrapping as a `hash_T` (`size_t`).
pub(in crate::editor) fn hash_hash(key: &[u8]) -> usize {
    let Some((&first, rest)) = key.split_first() else {
        return 0;
    };
    let mut h = usize::from(first);
    if h == 0 {
        return 0;
    }
    for &b in rest {
        h = h.wrapping_mul(101).wrapping_add(usize::from(b));
    }
    h
}

/// Neovim's `func_hashtab` (`hashtab.c`): the slots whose order `list_functions` walks, with the same growth, cleanup of
/// removed items and probing. Keys are the function names.
#[derive(Clone)]
pub(in crate::editor) struct HashTab {
    slots: Vec<Slot>,
    used: usize,
    filled: usize,
}

impl Default for HashTab {
    fn default() -> Self {
        HashTab {
            slots: (0..HT_INIT_SIZE).map(|_| Slot::Empty).collect(),
            used: 0,
            filled: 0,
        }
    }
}

impl HashTab {
    /// `hash_lookup`: the slot of `key`, or the slot it goes in (the first removed one on the way, else the empty one).
    fn lookup(&self, key: &[u8], hash: usize) -> Result<usize, usize> {
        let mask = self.slots.len() - 1;
        let mut idx = hash & mask;
        let mut free: Option<usize> = None;
        match &self.slots[idx] {
            Slot::Empty => return Err(idx),
            Slot::Removed => free = Some(idx),
            Slot::Key(k) if k.as_bytes() == key => return Ok(idx),
            Slot::Key(_) => {}
        }
        let mut perturb = hash;
        loop {
            idx = idx.wrapping_mul(5).wrapping_add(perturb).wrapping_add(1);
            perturb >>= PERTURB_SHIFT;
            let i = idx & mask;
            match &self.slots[i] {
                Slot::Empty => return Err(free.unwrap_or(i)),
                Slot::Removed => {
                    if free.is_none() {
                        free = Some(i);
                    }
                }
                Slot::Key(k) if k.as_bytes() == key => return Ok(i),
                Slot::Key(_) => {}
            }
        }
    }

    /// `hash_may_resize(ht, 0)`.
    fn may_resize(&mut self) {
        let oldsize = self.slots.len();
        if self.filled < HT_INIT_SIZE - 1 && oldsize == HT_INIT_SIZE {
            return;
        }
        if self.filled * 3 < oldsize * 2 && self.used > oldsize / 5 {
            return;
        }
        let minsize = if self.used > 1000 {
            self.used * 2
        } else {
            self.used * 4
        };
        let mut newsize = HT_INIT_SIZE;
        while newsize < minsize {
            newsize <<= 1;
        }
        if newsize != HT_INIT_SIZE && newsize == oldsize && self.filled * 3 < oldsize * 2 {
            return;
        }
        let old = std::mem::replace(&mut self.slots, (0..newsize).map(|_| Slot::Empty).collect());
        let mask = newsize - 1;
        for slot in old {
            if let Slot::Key(k) = slot {
                let hash = hash_hash(k.as_bytes());
                let mut idx = hash & mask;
                if !matches!(self.slots[idx], Slot::Empty) {
                    let mut perturb = hash;
                    loop {
                        idx = idx.wrapping_mul(5).wrapping_add(perturb).wrapping_add(1);
                        perturb >>= PERTURB_SHIFT;
                        let i = idx & mask;
                        if matches!(self.slots[i], Slot::Empty) {
                            idx = i;
                            break;
                        }
                    }
                }
                self.slots[idx] = Slot::Key(k);
            }
        }
        self.filled = self.used;
    }

    /// `hash_add`.
    pub(in crate::editor) fn add(&mut self, key: RcStr) {
        let hash = hash_hash(key.as_bytes());
        let Err(i) = self.lookup(key.as_bytes(), hash) else {
            return;
        };
        if matches!(self.slots[i], Slot::Empty) {
            self.filled += 1;
        }
        self.slots[i] = Slot::Key(key);
        self.used += 1;
        self.may_resize();
    }

    /// `hash_remove`.
    pub(in crate::editor) fn remove(&mut self, key: &str) {
        let hash = hash_hash(key.as_bytes());
        if let Ok(i) = self.lookup(key.as_bytes(), hash) {
            self.slots[i] = Slot::Removed;
            self.used -= 1;
            self.may_resize();
        }
    }

    /// The keys in the order of the slots (`list_functions` scans `ht_array`).
    pub(in crate::editor) fn in_order(&self) -> Vec<RcStr> {
        self.slots
            .iter()
            .filter_map(|s| match s {
                Slot::Key(k) => Some(k.clone()),
                _ => None,
            })
            .collect()
    }
}
