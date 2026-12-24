//! Neovim's hashtable (`hashtab.c`): every Dictionary, scope of variables and the function table. Walking it yields the
//! slot order Neovim's `HASHTAB_ITER` does, so `string()`, `keys()`, `items()`, `:let`... list keys as Neovim does.

use super::value::RcStr;

/// `HT_INIT_SIZE`: the size of a new hashtable.
pub(in crate::editor) const HT_INIT_SIZE: usize = 16;
/// `PERTURB_SHIFT`.
const PERTURB_SHIFT: u32 = 5;

// SAFETY: the keys are `RcStr`, which owns no `Gc`; the values are visited.
unsafe impl<V: dumpster::Visitor, T: dumpster::TraceWith<V>> dumpster::TraceWith<V> for HashTab<T> {
    fn accept(&self, visitor: &mut V) -> Result<(), ()> {
        self.values().try_for_each(|v| v.accept(visitor))
    }
}

/// A slot of Neovim's hashtable: `hi_key` NULL, `HI_KEY_REMOVED`, or the key with its `hi_hash` and the item.
#[derive(Clone)]
pub(in crate::editor) enum Slot<T> {
    Empty,
    Removed,
    Key(usize, RcStr, T),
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

/// `hashtab_T`: the slots with the same growth, cleanup of removed items, probing and locking as Neovim's.
#[derive(Clone)]
pub(in crate::editor) struct HashTab<T> {
    slots: Vec<Slot<T>>,
    used: usize,
    filled: usize,
    locked: u32,
}

impl<T> Default for HashTab<T> {
    fn default() -> Self {
        HashTab {
            slots: (0..HT_INIT_SIZE).map(|_| Slot::Empty).collect(),
            used: 0,
            filled: 0,
            locked: 0,
        }
    }
}

impl<T> HashTab<T> {
    /// `hash_lookup`: the slot of `key`, or the slot it goes in (the first removed one on the way, else the empty one).
    fn lookup(&self, key: &[u8], hash: usize) -> Result<usize, usize> {
        let mask = self.slots.len() - 1;
        let mut idx = hash & mask;
        let mut free: Option<usize> = None;
        match &self.slots[idx] {
            Slot::Empty => return Err(idx),
            Slot::Removed => free = Some(idx),
            Slot::Key(h, k, _) if *h == hash && k.as_bytes() == key => return Ok(idx),
            Slot::Key(..) => {}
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
                Slot::Key(h, k, _) if *h == hash && k.as_bytes() == key => return Ok(i),
                Slot::Key(..) => {}
            }
        }
    }

    fn find(&self, key: &str) -> Option<usize> {
        self.lookup(key.as_bytes(), hash_hash(key.as_bytes())).ok()
    }

    /// `hash_may_resize(ht, 0)`.
    fn may_resize(&mut self) {
        if self.locked > 0 {
            return;
        }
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
            if let Slot::Key(hash, k, v) = slot {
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
                self.slots[idx] = Slot::Key(hash, k, v);
            }
        }
        self.filled = self.used;
    }

    /// `hash_lock`: no resizing until `unlock` (`filter()`, `extend(, , 'move')` remove items while walking).
    pub(in crate::editor) fn lock(&mut self) {
        self.locked += 1;
    }

    /// `hash_unlock`: may shrink the table.
    pub(in crate::editor) fn unlock(&mut self) {
        self.locked -= 1;
        self.may_resize();
    }

    pub(in crate::editor) fn len(&self) -> usize {
        self.used
    }

    pub(in crate::editor) fn is_empty(&self) -> bool {
        self.used == 0
    }

    pub(in crate::editor) fn get(&self, key: &str) -> Option<&T> {
        match &self.slots[self.find(key)?] {
            Slot::Key(_, _, v) => Some(v),
            _ => None,
        }
    }

    pub(in crate::editor) fn get_mut(&mut self, key: &str) -> Option<&mut T> {
        let i = self.find(key)?;
        match &mut self.slots[i] {
            Slot::Key(_, _, v) => Some(v),
            _ => None,
        }
    }

    pub(in crate::editor) fn contains_key(&self, key: &str) -> bool {
        self.find(key).is_some()
    }

    /// Sets the item of `key` in place, or `hash_add_item`s it: the old item if there was one.
    pub(in crate::editor) fn insert(&mut self, key: RcStr, v: T) -> Option<T> {
        let hash = hash_hash(key.as_bytes());
        match self.lookup(key.as_bytes(), hash) {
            Ok(i) => match &mut self.slots[i] {
                Slot::Key(_, _, old) => Some(std::mem::replace(old, v)),
                _ => unreachable!("a found key"),
            },
            Err(i) => {
                if matches!(self.slots[i], Slot::Empty) {
                    self.filled += 1;
                }
                self.slots[i] = Slot::Key(hash, key, v);
                self.used += 1;
                self.may_resize();
                None
            }
        }
    }

    /// `hash_remove`.
    pub(in crate::editor) fn remove(&mut self, key: &str) -> Option<T> {
        let i = self.find(key)?;
        let Slot::Key(_, _, v) = std::mem::replace(&mut self.slots[i], Slot::Removed) else {
            unreachable!("a found key")
        };
        self.used -= 1;
        self.may_resize();
        Some(v)
    }

    /// The items in slot order (`HASHTAB_ITER`).
    pub(in crate::editor) fn iter(&self) -> impl Iterator<Item = (&RcStr, &T)> {
        self.slots.iter().filter_map(|s| match s {
            Slot::Key(_, k, v) => Some((k, v)),
            _ => None,
        })
    }

    pub(in crate::editor) fn iter_mut(&mut self) -> impl Iterator<Item = (&RcStr, &mut T)> {
        self.slots.iter_mut().filter_map(|s| match s {
            Slot::Key(_, k, v) => Some((&*k, v)),
            _ => None,
        })
    }

    pub(in crate::editor) fn keys(&self) -> impl Iterator<Item = &RcStr> {
        self.iter().map(|(k, _)| k)
    }

    pub(in crate::editor) fn values(&self) -> impl Iterator<Item = &T> {
        self.iter().map(|(_, v)| v)
    }

    pub(in crate::editor) fn values_mut(&mut self) -> impl Iterator<Item = &mut T> {
        self.iter_mut().map(|(_, v)| v)
    }
}

impl<T> std::ops::Index<&str> for HashTab<T> {
    type Output = T;
    fn index(&self, key: &str) -> &T {
        self.get(key).expect("a key of the table")
    }
}

/// `tv_dict_add` of each item in turn: the order the items come in decides the slots of colliding keys.
impl<T> FromIterator<(RcStr, T)> for HashTab<T> {
    fn from_iter<I: IntoIterator<Item = (RcStr, T)>>(iter: I) -> Self {
        let mut ht = HashTab::default();
        for (k, v) in iter {
            ht.insert(k, v);
        }
        ht
    }
}

impl<T> IntoIterator for HashTab<T> {
    type Item = (RcStr, T);
    type IntoIter =
        std::iter::FilterMap<std::vec::IntoIter<Slot<T>>, fn(Slot<T>) -> Option<(RcStr, T)>>;
    fn into_iter(self) -> Self::IntoIter {
        self.slots.into_iter().filter_map(|s| match s {
            Slot::Key(_, k, v) => Some((k, v)),
            _ => None,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(miri, ignore = "safe logic, no unsafe reached")]
    #[test]
    fn keys_walk_neovims_slots() {
        // `:echo {"zeta":1,"alpha":2,"mid":3,"b":4}` on Neovim 0.13.
        let ht: HashTab<i32> = [("zeta", 1), ("alpha", 2), ("mid", 3), ("b", 4)]
            .into_iter()
            .map(|(k, v)| (RcStr::from(k), v))
            .collect();
        let keys: Vec<&str> = ht.keys().map(|k| &**k).collect();
        assert_eq!(keys, ["b", "zeta", "mid", "alpha"]);
        let mut ht = ht;
        assert_eq!(ht.remove("mid"), Some(3));
        assert_eq!(ht.insert("b".into(), 5), Some(4));
        assert_eq!(ht["b"], 5);
        assert_eq!(ht.len(), 3);
    }
}
