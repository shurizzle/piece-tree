//! The frames of Neovim (`frame_T` in `window.c`): the size of every window and of every row and column of windows, and what
//! `win_setheight_win`, `win_setwidth_win` and `winframe_remove` do to them.
//!
//! A frame has the size of its window plus what is drawn with it: the status row below (`w_status_height`) and the separator column
//! to the right (`w_vsep_width`, 0 for a window at the right edge of the screen). A row or a column of frames is the sum of
//! them. `Frames::of` reads them from the layout of the windows (`Split` and the areas it gives them), `Frames::apply` puts the
//! sizes back in it.

use super::windows::{Child, Rect, Split};

#[derive(Clone, Debug)]
pub(super) struct Frame {
    /// The window of a leaf.
    pub win: Option<usize>,
    /// A row of frames side by side (else a column), when there is no window.
    pub row: bool,
    pub kids: Vec<Frame>,
    /// `fr_width`, `fr_height`.
    pub w: isize,
    pub h: isize,
    /// The rows below the text of the window of a leaf (`w_status_height + w_hsep_height`).
    pub st: isize,
    /// The rows above the text of the window of a leaf (`w_winbar_height`).
    pub wb: isize,
}

/// What the algorithms read of the options and the windows.
pub(super) struct FrameCtx<'a> {
    /// `'winminheight'`, `'winminwidth'`, `'winheight'`, `'winwidth'`.
    pub wmh: isize,
    pub wmw: isize,
    /// `Columns`, `Rows`, 'cmdheight' (changed by a layout that does not fill the screen) and `min_set_ch`.
    pub columns: isize,
    pub rows_total: isize,
    /// How much higher the only window of an unflattened top frame is than the top frame (`Editor::dh`): its frame is `h + unflat_dh`.
    pub unflat_dh: isize,
    /// The status row `win_split_ins` gave the only window (`need_status`) before it made the window taller: it is below the window, not in its frame.
    pub unflat_status: isize,
    pub cmdheight: std::cell::Cell<isize>,
    pub min_set_ch: isize,
    /// `'winfixheight'`, `'winfixwidth'` of a window.
    pub wfh: &'a dyn Fn(usize) -> bool,
    pub wfw: &'a dyn Fn(usize) -> bool,
    /// The current window: with 'winminheight' or 'winminwidth' 0 it still takes one row or column (`frame_minheight(frp, NULL)`).
    pub cur: Option<usize>,
    /// `winframe_remove` leaves its frame unflattened until `win_split_ins` is done: the top frame is still a column that holds the
    /// frame of `Frame`'s root alone.
    pub unflat: bool,
    /// The windows whose frame was resized by the operation.
    pub touched: &'a std::cell::RefCell<Vec<usize>>,
}

impl FrameCtx<'_> {
    /// The same, for `frame_minheight(frp, NOWIN)`: the current window has no extra row or column.
    fn nowin(&self) -> FrameCtx<'_> {
        FrameCtx {
            wmh: self.wmh,
            wmw: self.wmw,
            columns: self.columns,
            rows_total: self.rows_total,
            unflat_dh: self.unflat_dh,
            unflat_status: self.unflat_status,
            cmdheight: self.cmdheight.clone(),
            min_set_ch: self.min_set_ch,
            wfh: self.wfh,
            wfw: self.wfw,
            cur: None,
            unflat: self.unflat,
            touched: self.touched,
        }
    }
}

impl Frame {
    /// The frames of `split`, with the sizes the windows have in `rects`; `right`: the frame ends at the right edge of the screen.
    /// The frames of `split`, with the sizes the windows have in `rects`; `right`: the frame ends at the right edge of the screen; a
    /// window is `dh(id)` rows higher than its frame (`Editor::dh`).
    pub fn of_dh(
        split: &Split,
        rects: &[(usize, Rect)],
        right: bool,
        dh: &dyn Fn(usize) -> isize,
        below: &dyn Fn(usize) -> isize,
        above: &dyn Fn(usize) -> isize,
    ) -> Frame {
        match split {
            Split::Win(id) => {
                let r = rects
                    .iter()
                    .find(|(w, _)| w == id)
                    .map(|(_, r)| *r)
                    .unwrap_or(Rect {
                        x: 0,
                        y: 0,
                        w: 1,
                        h: 1,
                    });
                Frame {
                    win: Some(*id),
                    row: false,
                    kids: Vec::new(),
                    w: r.w as isize + isize::from(!right),
                    h: r.h as isize - dh(*id),
                    st: below(*id),
                    wb: above(*id),
                }
            }
            Split::Row(v) | Split::Col(v) => {
                let row = matches!(split, Split::Row(_));
                let n = v.len();
                let kids: Vec<Frame> = v
                    .iter()
                    .enumerate()
                    .map(|(i, c)| {
                        Frame::of_dh(
                            &c.node,
                            rects,
                            right && (!row || i + 1 == n),
                            dh,
                            below,
                            above,
                        )
                    })
                    .collect();
                let (w, h) = if row {
                    (
                        kids.iter().map(|k| k.w).sum(),
                        kids.iter().map(|k| k.h).max().unwrap_or(0),
                    )
                } else {
                    (
                        kids.iter().map(|k| k.w).max().unwrap_or(0),
                        kids.iter().map(|k| k.h).sum(),
                    )
                };
                Frame {
                    win: None,
                    row,
                    kids,
                    w,
                    h,
                    st: 0,
                    wb: 0,
                }
            }
        }
    }

    /// Writes the sizes into `split` (the shape is the same as the one `of` read).
    pub fn apply(&self, split: &mut Split, right: bool) {
        let (Split::Row(v) | Split::Col(v)) = split else {
            return;
        };
        let (row, n) = (self.row, v.len());
        for (i, (c, f)) in v.iter_mut().zip(&self.kids).enumerate() {
            let r = right && (!row || i + 1 == n);
            let Child { node, size } = c;
            *size = Some(if row {
                (f.w - isize::from(!r)).max(0) as usize
            } else {
                f.h.max(0) as usize
            });
            f.apply(node, r);
        }
    }

    /// `frame_fixed_height`: a window with `'winfixheight'`; a row when one of its frames is fixed, a column when all are.
    fn fixed_height(&self, cx: &FrameCtx) -> bool {
        match self.win {
            Some(w) => (cx.wfh)(w),
            None if self.row => self.kids.iter().any(|k| k.fixed_height(cx)),
            None => self.kids.iter().all(|k| k.fixed_height(cx)),
        }
    }

    /// `frame_fixed_width`.
    fn fixed_width(&self, cx: &FrameCtx) -> bool {
        match self.win {
            Some(w) => (cx.wfw)(w),
            None if self.row => self.kids.iter().all(|k| k.fixed_width(cx)),
            None => self.kids.iter().any(|k| k.fixed_width(cx)),
        }
    }

    /// `frame_minheight(topframe, NULL)`, as `min_rows` takes it.
    pub fn total_min_height(&self, cx: &FrameCtx) -> isize {
        self.min_height(cx)
    }

    /// `frame_minheight(frp, NULL)`: 'winminheight' and the status row of each window.
    fn min_height(&self, cx: &FrameCtx) -> isize {
        match self.win {
            Some(w) => cx.wmh + self.st + self.wb + isize::from(cx.wmh == 0 && cx.cur == Some(w)),
            None if self.row => self
                .kids
                .iter()
                .map(|k| k.min_height(cx))
                .max()
                .unwrap_or(0),
            None => self.kids.iter().map(|k| k.min_height(cx)).sum(),
        }
    }

    /// `frame_minwidth(frp, NULL)`; `right`: the frame is at the right edge of the screen.
    fn min_width(&self, cx: &FrameCtx, right: bool) -> isize {
        match self.win {
            Some(w) => cx.wmw + isize::from(!right) + isize::from(cx.wmw == 0 && cx.cur == Some(w)),
            None if self.row => {
                let n = self.kids.len();
                self.kids
                    .iter()
                    .enumerate()
                    .map(|(i, k)| k.min_width(cx, right && i + 1 == n))
                    .sum()
            }
            None => self
                .kids
                .iter()
                .map(|k| k.min_width(cx, right))
                .max()
                .unwrap_or(0),
        }
    }

    /// `frame2win`: the first window of the frame.
    pub fn first_win(&self) -> usize {
        self.win.unwrap_or_else(|| self.kids[0].first_win())
    }

    fn at(&mut self, path: &[usize]) -> &mut Frame {
        path.iter().fold(self, |f, &i| &mut f.kids[i])
    }

    /// Whether the frame at `path` ends at the right edge of the screen.
    /// `at` without a mutable borrow.
    pub fn at_ref(&self, path: &[usize]) -> &Frame {
        path.iter().fold(self, |f, &i| &f.kids[i])
    }

    pub fn is_right(&self, path: &[usize]) -> bool {
        let mut f = self;
        for &i in path {
            if f.row && i + 1 != f.kids.len() {
                return false;
            }
            f = &f.kids[i];
        }
        true
    }

    /// The frames of `win_split_ins` for a window put on the far side of the whole layout (`WSP_TOP`/`WSP_BOT`): a leaf `new_id` of
    /// `new_size` rows or columns (plus its status row, or its separator) next to the frame `curfrp` (the top frame, or its first or
    /// last child when it has the layout of the split), which gives it the room. `status` is the status rows of the windows after it.
    #[allow(clippy::too_many_arguments)]
    pub fn insert_toplevel(
        &mut self,
        cx: &FrameCtx,
        status: isize,
        wb: isize,
        vertical: bool,
        top: bool,
        new_id: usize,
        new_size: isize,
    ) {
        let same = self.win.is_none() && self.row == vertical;
        let (w, h) = (self.w, self.h);
        if !same {
            let old = std::mem::replace(
                self,
                Frame {
                    win: None,
                    row: vertical,
                    kids: Vec::new(),
                    w,
                    h,
                    st: 0,
                    wb: 0,
                },
            );
            self.kids.push(old);
        }
        let leaf = if vertical {
            Frame {
                win: Some(new_id),
                row: false,
                kids: Vec::new(),
                w: new_size + isize::from(top),
                h,
                st: status,
                wb,
            }
        } else {
            Frame {
                win: Some(new_id),
                row: false,
                kids: Vec::new(),
                w,
                h: new_size + status,
                st: status,
                wb,
            }
        };
        let cur = if top { 0 } else { self.kids.len() - 1 };
        let cur_right = vertical && top && !same;
        let (lw, lh) = (leaf.w, leaf.h);
        if top {
            self.kids.insert(0, leaf);
        } else {
            self.kids.push(leaf);
        }
        let at = if top { cur + 1 } else { cur };
        let k = &mut self.kids[at];
        if vertical {
            let nw = k.w - lw;
            k.new_width(cx, nw, top, false, cur_right);
        } else {
            let nh = k.h - lh;
            k.new_height(cx, nh, top, false);
        }
    }

    /// `frame_new_height`: the height of the frame and of what it holds. A column gives the change to its bottom frame first (`topfirst`:
    /// to the top one), then to those next to it; `wfh` keeps the frames with a fixed height.
    fn new_height(&mut self, cx: &FrameCtx, height: isize, topfirst: bool, wfh: bool) {
        let mut height = height;
        if let Some(w) = self.win {
            // One window: the frame is as high as it is asked (a window can be 0 rows high); its window gets the height of the frame.
            cx.touched.borrow_mut().push(w);
        } else if self.row {
            loop {
                let mut again = false;
                for k in &mut self.kids {
                    k.new_height(cx, height, topfirst, wfh);
                    if k.h > height {
                        // Could not fit the windows: the whole row is made higher.
                        height = k.h;
                        again = true;
                        break;
                    }
                }
                if !again {
                    break;
                }
            }
        } else {
            let n = self.kids.len();
            let mut i = 0usize;
            if wfh {
                // Past the frames with a fixed height.
                while self.kids[i].fixed_height(cx) {
                    i += 1;
                    if i == n {
                        return;
                    }
                }
            }
            if !topfirst {
                i = n - 1;
                if wfh {
                    while self.kids[i].fixed_height(cx) {
                        if i == 0 {
                            break;
                        }
                        i -= 1;
                    }
                }
            }
            let mut extra = height - self.h;
            let mut cur = Some(i);
            if extra < 0 {
                // Smaller: the bottom frame first, those above when needed.
                while let Some(i) = cur {
                    let h = self.kids[i].min_height(cx);
                    if self.kids[i].h + extra < h {
                        extra += self.kids[i].h - h;
                        self.kids[i].new_height(cx, h, topfirst, wfh);
                    } else {
                        let nh = self.kids[i].h + extra;
                        self.kids[i].new_height(cx, nh, topfirst, wfh);
                        break;
                    }
                    cur = self.step(i, topfirst, wfh, true, cx);
                    // Increase `height` if the frames could not be reduced enough.
                    if cur.is_none() {
                        height -= extra;
                    }
                }
            } else if extra > 0 {
                let nh = self.kids[i].h + extra;
                self.kids[i].new_height(cx, nh, topfirst, wfh);
            }
        }
        self.h = height;
    }

    /// The next frame of a column or row to take from (`fr_next`/`fr_prev`), skipping the fixed ones when `wf`.
    fn step(
        &self,
        i: usize,
        forward: bool,
        wf: bool,
        height: bool,
        cx: &FrameCtx,
    ) -> Option<usize> {
        let mut j = i;
        loop {
            if forward {
                j += 1;
                if j >= self.kids.len() {
                    return None;
                }
            } else {
                if j == 0 {
                    return None;
                }
                j -= 1;
            }
            let fixed = if height {
                self.kids[j].fixed_height(cx)
            } else {
                self.kids[j].fixed_width(cx)
            };
            if !(wf && fixed) {
                return Some(j);
            }
        }
    }

    /// `frame_new_width`; `right`: the frame is at the right edge of the screen.
    fn new_width(&mut self, cx: &FrameCtx, width: isize, leftfirst: bool, wfw: bool, right: bool) {
        let mut width = width;
        if self.win.is_some() {
            // One window.
        } else if !self.row {
            loop {
                let mut again = false;
                for k in &mut self.kids {
                    k.new_width(cx, width, leftfirst, wfw, right);
                    if k.w > width {
                        width = k.w;
                        again = true;
                        break;
                    }
                }
                if !again {
                    break;
                }
            }
        } else {
            let n = self.kids.len();
            let mut i = 0usize;
            if wfw {
                while self.kids[i].fixed_width(cx) {
                    i += 1;
                    if i == n {
                        return;
                    }
                }
            }
            if !leftfirst {
                i = n - 1;
                if wfw {
                    while self.kids[i].fixed_width(cx) {
                        if i == 0 {
                            break;
                        }
                        i -= 1;
                    }
                }
            }
            let mut extra = width - self.w;
            let mut cur = Some(i);
            if extra < 0 {
                while let Some(i) = cur {
                    let kr = right && i + 1 == n;
                    let w = self.kids[i].min_width(cx, kr);
                    if self.kids[i].w + extra < w {
                        extra += self.kids[i].w - w;
                        self.kids[i].new_width(cx, w, leftfirst, wfw, kr);
                    } else {
                        let nw = self.kids[i].w + extra;
                        self.kids[i].new_width(cx, nw, leftfirst, wfw, kr);
                        break;
                    }
                    cur = self.step(i, leftfirst, wfw, false, cx);
                    if cur.is_none() {
                        width -= extra;
                    }
                }
            } else if extra > 0 {
                let kr = right && i + 1 == n;
                let nw = self.kids[i].w + extra;
                self.kids[i].new_width(cx, nw, leftfirst, wfw, kr);
            }
        }
        self.w = width;
    }

    /// `frame_setheight(curfrp, height)` for the frame at `path`: the frames next to it give or take the rows, and when they cannot the
    /// frame that holds it is made taller or shorter first.
    pub fn set_height(&mut self, cx: &FrameCtx, path: &[usize], height: isize) {
        let (cur_h, cur_w) = {
            let f = self.at(path);
            (f.h, f.w)
        };
        // Already the height wanted.
        if cur_h == height {
            return;
        }
        if path.is_empty() && cx.unflat {
            // The frame is the only one of a column that is the top frame: it can take the rows between the last window and the
            // command line, which the top frame then has (`frame_setheight` of a column: `take > 0 && room_cmdline > 0`).
            let child = self.h + cx.unflat_dh;
            if child == height {
                return;
            }
            let room_cmdline =
                (cx.rows_total - cx.cmdheight.get() - child - cx.unflat_status).max(0);
            let height = height.min(child + room_cmdline);
            let top = self.h
                + if height > child {
                    room_cmdline.min(height - child)
                } else {
                    0
                };
            self.new_height(cx, height, false, false);
            self.h = self.h.max(top);
            return;
        }
        if path.is_empty() {
            // The top frame: the command line gets the rows (`frame_new_height(.., set_ch)`).
            if height > 0 {
                let new_ch = cx.min_set_ch.max(cx.cmdheight.get() + self.h - height);
                cx.cmdheight.set(new_ch);
                let height = height.min(cx.rows_total - new_ch);
                self.new_height(cx, height, false, false);
            }
            return;
        }
        let (parent_path, i) = (&path[..path.len() - 1], path[path.len() - 1]);
        if self.at(parent_path).row {
            // Frames side by side are all as high: their least height is the least.
            let h = self.at(parent_path).min_height(cx);
            self.set_height(cx, parent_path, height.max(h));
            return;
        }
        // Frames above and below: only those of the column change, when there is room.
        let mut height = height;
        let (mut room, mut room_reserved, mut room_cmdline);
        let mut run = 1;
        loop {
            room = 0;
            room_reserved = 0;
            let parent = self.at(parent_path);
            for (j, f) in parent.kids.iter().enumerate() {
                if j != i && f.win.is_some_and(|w| (cx.wfh)(w)) {
                    room_reserved += f.h;
                }
                room += f.h;
                if j != i {
                    room -= f.min_height(cx);
                }
            }
            // Rows between the last window and the command line (the layout does not fill the screen after `'cmdheight'` grew).
            room_cmdline = if cur_w != cx.columns {
                0
            } else {
                (cx.rows_total - cx.cmdheight.get() - self.bottom()).max(0)
            };
            if height <= room + room_cmdline {
                break;
            }
            if run == 2 || cur_w == cx.columns {
                height = room + room_cmdline;
                break;
            }
            // Not enough room: the frame that holds this one is made taller first.
            let (ph, pmin) = {
                let p = self.at(parent_path);
                (p.h, p.min_height(cx))
            };
            let _ = ph;
            self.set_height(cx, parent_path, height + pmin - cx.wmh - 1);
            run += 1;
        }
        let parent = self.at(parent_path);
        let mut take = height - parent.kids[i].h;
        // If there is not enough room the fixed windows are made smaller too.
        if height > room + room_cmdline - room_reserved {
            room_reserved = room + room_cmdline - height;
        }
        // Only fixed windows and the window gets smaller: the other windows get taller.
        if take < 0 && room - parent.kids[i].h <= room_reserved {
            room_reserved = 0;
        }
        // The rows of the command line are used first.
        if take > 0 && room_cmdline > 0 {
            let used = room_cmdline.min(take);
            take -= used;
            self.h += used;
        }
        let parent = self.at(parent_path);
        parent.kids[i].new_height(cx, height, false, false);
        // The frames after this one give first, then those before it.
        for run in 0..2 {
            let mut cur = if run == 0 {
                (i + 1 < parent.kids.len()).then_some(i + 1)
            } else {
                i.checked_sub(1)
            };
            while let Some(j) = cur {
                if take == 0 {
                    break;
                }
                let h = parent.kids[j].min_height(cx);
                let fh = parent.kids[j].h;
                if room_reserved > 0 && parent.kids[j].win.is_some_and(|w| (cx.wfh)(w)) {
                    if room_reserved >= fh {
                        room_reserved -= fh;
                    } else {
                        if fh - room_reserved > take {
                            room_reserved = fh - take;
                        }
                        take -= fh - room_reserved;
                        parent.kids[j].new_height(cx, room_reserved, false, false);
                        room_reserved = 0;
                    }
                } else if fh - take < h {
                    take -= fh - h;
                    parent.kids[j].new_height(cx, h, false, false);
                } else {
                    parent.kids[j].new_height(cx, fh - take, false, false);
                    take = 0;
                }
                cur = if run == 0 {
                    (j + 1 < parent.kids.len()).then_some(j + 1)
                } else {
                    j.checked_sub(1)
                };
            }
        }
        // The column is as high as its frames are; the top frame keeps its own height (`Editor::top_h`: it took the rows between the
        // last window and the command line).
        if !parent_path.is_empty() {
            parent.h = parent.kids.iter().map(|k| k.h).sum();
        }
        let _ = cur_h;
    }

    /// Sets the rows below the text of window `id` (`w_status_height` set before a frame is resized).
    pub fn set_st(&mut self, id: usize, st: isize) {
        if let Some(p) = self.path_to(id) {
            self.at(&p).st = st;
        }
    }

    /// Sets the rows above the text of window `id` (`w_winbar_height`).
    pub fn set_wb(&mut self, id: usize, wb: isize) {
        if let Some(p) = self.path_to(id) {
            self.at(&p).wb = wb;
        }
    }

    /// `find_horizontally_resizable_frame`: the frame `fr` (the path to window `id`), or the frame above or holding it, that has a row
    /// to give to a winbar. None when only `fr` has room (which does not count) or there is none.
    pub fn winbar_donor(&self, cx: &FrameCtx, path: &[usize]) -> Option<Vec<usize>> {
        let mut p = path.to_vec();
        loop {
            let f = self.at_ref(&p);
            if f.h > f.min_height(cx) {
                return (p != path).then_some(p);
            }
            if p.is_empty() {
                return None;
            }
            // In a column of frames go to the frame above; at the top or in a row go to the parent.
            let parent_path = &p[..p.len() - 1];
            if !self.at_ref(parent_path).row && p[p.len() - 1] > 0 {
                *p.last_mut().expect("a step") -= 1;
            } else {
                p = parent_path.to_vec();
            }
        }
    }

    /// `resize_frame_for_winbar`: take a row from the frame `donor` and give it to the window at `path` (its frame grows by one).
    pub fn take_row_for_winbar(&mut self, cx: &FrameCtx, path: &[usize], donor: &[usize]) {
        let dh = self.at_ref(donor).h;
        self.at(donor).new_height(cx, dh - 1, false, false);
        self.at(path).h += 1;
        self.fix_heights();
    }

    /// `last_status_rec` for the bottom windows `gain` that get a status row (in layout order): the row is taken from the window
    /// itself or, when it is as small as it gets (`frame_minheight` counting the row that is set first), from the frame above or the
    /// frame that holds it (`resize_frame_for_status`, `find_horizontally_resizable_frame`). Returns the windows no frame could give a
    /// row to (`E36`): Neovim leaves their status row set, so the window is one row higher than its frame.
    pub fn gain_status(&mut self, cx: &FrameCtx, gain: &[usize]) -> Vec<usize> {
        let mut failed = Vec::new();
        for &id in gain {
            let Some(path) = self.path_to(id) else {
                continue;
            };
            self.at(&path).st = 1;
            let mut p = path.clone();
            let found = loop {
                let f = self.at(&p);
                if f.h > f.min_height(cx) {
                    break true;
                }
                match p.last().copied() {
                    None => break false,
                    Some(i) if i > 0 && !self.at(&p[..p.len() - 1]).row => {
                        *p.last_mut().expect("a step") -= 1
                    }
                    Some(_) => {
                        p.pop();
                    }
                }
            };
            if !found {
                failed.push(id);
                continue;
            }
            // The donor is the window's own frame (its text shrinks, the frame stays) or another one, which gives a row to the frame.
            if p != path {
                let h = self.at(&p).h;
                self.at(&p).new_height(cx, h - 1, false, false);
                self.at(&path).h += 1;
            }
            self.fix_heights();
        }
        failed
    }

    /// `frame_new_height(topframe, height + delta, topfirst = false, wfh = false)`: the rows are taken from (or given to) the frames at
    /// the bottom first.
    pub fn resize_top(&mut self, cx: &FrameCtx, delta: isize) {
        let h = self.h + delta;
        self.new_height(cx, h, false, false);
    }

    /// The row below the last window of the frame, from its top: what its frames add up to (the frame itself can be higher, see
    /// `Editor::top_h`). `frame_setheight` takes its `room_cmdline` from the last window.
    fn bottom(&self) -> isize {
        if self.win.is_none() && !self.row {
            self.kids.iter().map(|k| k.h).sum()
        } else {
            self.h
        }
    }

    /// `frame_fix_height`: a column is as high as its frames, a row as the highest.
    fn fix_heights(&mut self) {
        if self.win.is_some() {
            return;
        }
        for k in &mut self.kids {
            k.fix_heights();
        }
        self.h = if self.row {
            self.kids.iter().map(|k| k.h).max().unwrap_or(0)
        } else {
            self.kids.iter().map(|k| k.h).sum()
        };
    }

    /// `frame_new_height(fr, height, topfirst, false, true)`: at the top frame 'cmdheight' takes the change.
    fn new_height_ch(&mut self, cx: &FrameCtx, top: bool, height: isize, topfirst: bool) {
        let mut height = height;
        if top {
            let new_ch = cx.min_set_ch.max(cx.cmdheight.get() + self.h - height);
            cx.cmdheight.set(new_ch);
            height = height.min(cx.rows_total - new_ch);
        }
        self.new_height(cx, height, topfirst, false);
    }

    /// `win_drag_status_line`: the status row of the window at `path` moves `offset` rows down (up when negative), as far as there
    /// is room; the frames below or above give the rows, the command line too when the last status row is dragged.
    pub fn drag_status_line(&mut self, cx: &FrameCtx, path: &[usize], offset: isize) {
        // `curfr` and `fr`: the frame that is resized and the column it is in (both the top frame when there is no such column).
        let mut cur = path.to_vec();
        let mut fr = path.to_vec();
        if fr.pop().is_some() && self.at_ref(&fr).row {
            cur = fr.clone();
            fr.pop();
        }
        // The last frame of a column: the column is resized instead (two up, past a row of frames).
        while !cur.is_empty() && cur[cur.len() - 1] + 1 == self.at_ref(&fr).kids.len() {
            fr.pop();
            cur = fr.clone();
            fr.pop();
        }
        let up = offset < 0;
        let mut offset = offset.abs();
        let Some(&i) = cur.last() else {
            // The top frame: the command line gives or takes the rows.
            let room = if up {
                self.h - self.min_height(cx)
            } else {
                (cx.cmdheight.get() - isize::from(cx.min_set_ch > 0)).max(0)
            };
            offset = offset.min(room);
            if offset > 0 {
                let h = if up { self.h - offset } else { self.h + offset };
                self.new_height_ch(cx, true, h, false);
            }
            return;
        };
        let col = self.at(&fr);
        let room: isize = if up {
            col.kids[..=i].iter()
        } else {
            col.kids[i + 1..].iter()
        }
        .map(|k| k.h - k.min_height(cx))
        .sum();
        offset = offset.min(room);
        if offset <= 0 {
            return;
        }
        // The frame below the status row grows when it goes up, the one above it when it goes down.
        let grow = if up { i + 1 } else { i };
        let h = col.kids[grow].h + offset;
        col.kids[grow].new_height(cx, h, up, false);
        let mut j = Some(if up { i } else { i + 1 });
        while let Some(k) = j.filter(|&k| k < col.kids.len() && offset > 0) {
            let n = col.kids[k].min_height(cx);
            if col.kids[k].h - offset <= n {
                offset -= col.kids[k].h - n;
                col.kids[k].new_height(cx, n, !up, false);
            } else {
                let h = col.kids[k].h - offset;
                col.kids[k].new_height(cx, h, !up, false);
                break;
            }
            j = if up { k.checked_sub(1) } else { Some(k + 1) };
        }
    }

    /// `win_drag_vsep_line`: the separator column of the window at `path` moves `offset` columns right (left when negative), as far
    /// as there is room.
    pub fn drag_vsep_line(&mut self, cx: &FrameCtx, path: &[usize], offset: isize) {
        let mut cur = path.to_vec();
        let mut fr = path.to_vec();
        if fr.pop().is_none() {
            return;
        }
        // The parent is a column: its parent is the row.
        if !self.at_ref(&fr).row {
            if fr.is_empty() {
                return;
            }
            cur = fr.clone();
            fr.pop();
        }
        // The last frame of a row: a row that holds it is resized instead.
        while cur[cur.len() - 1] + 1 == self.at_ref(&fr).kids.len() {
            if fr.is_empty() {
                break;
            }
            cur = fr.clone();
            fr.pop();
            if !fr.is_empty() {
                cur = fr.clone();
                fr.pop();
            }
        }
        let i = cur[cur.len() - 1];
        // shortcut: the row climbed to is in a column (`fr` is a column) that holds a window: Neovim then gives that window more
        // columns than the screen has, which the layout of rim cannot hold; nothing moves, upgrade if a script needs that width
        if !self.at_ref(&fr).row && self.at_ref(&fr).kids.iter().any(|k| k.win.is_some()) {
            return;
        }
        let left = offset < 0;
        let mut offset = offset.abs();
        let right_edge = self.is_right(&fr);
        let row = self.at(&fr);
        let n = row.kids.len();
        let is_right = |k: usize| right_edge && k + 1 == n;
        let room: isize = (if left { 0..i + 1 } else { i + 1..n })
            .map(|k| row.kids[k].w - row.kids[k].min_width(cx, is_right(k)))
            .sum();
        offset = offset.min(room);
        // No room, or the rightmost window: nothing moves.
        if offset <= 0 || (left && i + 1 == n) {
            return;
        }
        let grow = if left { i + 1 } else { i };
        let w = row.kids[grow].w + offset;
        row.kids[grow].new_width(cx, w, left, false, is_right(grow));
        let mut j = Some(if left { i } else { i + 1 });
        while let Some(k) = j.filter(|&k| k < n && offset > 0) {
            let m = row.kids[k].min_width(cx, is_right(k));
            if row.kids[k].w - offset <= m {
                offset -= row.kids[k].w - m;
                row.kids[k].new_width(cx, m, !left, false, is_right(k));
            } else {
                let w = row.kids[k].w - offset;
                row.kids[k].new_width(cx, w, !left, false, is_right(k));
                break;
            }
            j = if left { k.checked_sub(1) } else { Some(k + 1) };
        }
    }

    /// `frame_setwidth(curfrp, width)` for the frame at `path`.
    pub fn set_width(&mut self, cx: &FrameCtx, path: &[usize], width: isize) {
        let cur_w = self.at(path).w;
        if cur_w == width {
            return;
        }
        if path.is_empty() {
            // The top frame cannot change its width.
            return;
        }
        let (parent_path, i) = (&path[..path.len() - 1], path[path.len() - 1]);
        if !self.at(parent_path).row {
            // Frames above and below are all as wide.
            let right = self.is_right(parent_path);
            let w = self.at(parent_path).min_width(cx, right);
            self.set_width(cx, parent_path, width.max(w));
            return;
        }
        let mut width = width;
        let (mut room, mut room_reserved);
        let mut run = 1;
        let right_of_parent = self.is_right(parent_path);
        loop {
            room = 0;
            room_reserved = 0;
            let parent = self.at(parent_path);
            let n = parent.kids.len();
            for (j, f) in parent.kids.iter().enumerate() {
                if j != i && f.win.is_some_and(|w| (cx.wfw)(w)) {
                    room_reserved += f.w;
                }
                room += f.w;
                if j != i {
                    room -= f.min_width(cx, right_of_parent && j + 1 == n);
                }
            }
            if width <= room {
                break;
            }
            let cur_h = self.at(path).h;
            if run == 2 || cur_h >= cx.rows_total - cx.cmdheight.get() {
                width = room;
                break;
            }
            let pmin = {
                let p = self.at(parent_path);
                p.min_width(cx, right_of_parent)
            };
            self.set_width(cx, parent_path, width + pmin - cx.wmw - 1);
            run += 1;
        }
        let parent = self.at(parent_path);
        let n = parent.kids.len();
        let mut take = width - parent.kids[i].w;
        if width > room - room_reserved {
            room_reserved = room - width;
        }
        if take < 0 && room - parent.kids[i].w < room_reserved {
            room_reserved = 0;
        }
        parent.kids[i].new_width(cx, width, false, false, right_of_parent && i + 1 == n);
        for run in 0..2 {
            let mut cur = if run == 0 {
                (i + 1 < n).then_some(i + 1)
            } else {
                i.checked_sub(1)
            };
            while let Some(j) = cur {
                if take == 0 {
                    break;
                }
                let kr = right_of_parent && j + 1 == n;
                let w = parent.kids[j].min_width(cx, kr);
                let fw = parent.kids[j].w;
                if room_reserved > 0 && parent.kids[j].win.is_some_and(|x| (cx.wfw)(x)) {
                    if room_reserved >= fw {
                        room_reserved -= fw;
                    } else {
                        if fw - room_reserved > take {
                            room_reserved = fw - take;
                        }
                        take -= fw - room_reserved;
                        parent.kids[j].new_width(cx, room_reserved, false, false, kr);
                        room_reserved = 0;
                    }
                } else if fw - take < w {
                    take -= fw - w;
                    parent.kids[j].new_width(cx, w, false, false, kr);
                } else {
                    parent.kids[j].new_width(cx, fw - take, false, false, kr);
                    take = 0;
                }
                cur = if run == 0 {
                    (j + 1 < n).then_some(j + 1)
                } else {
                    j.checked_sub(1)
                };
            }
        }
        parent.w = parent.kids.iter().map(|k| k.w).sum();
    }

    /// The path to the leaf of window `id`.
    pub fn path_to(&self, id: usize) -> Option<Vec<usize>> {
        if self.win == Some(id) {
            return Some(Vec::new());
        }
        self.kids.iter().enumerate().find_map(|(i, k)| {
            k.path_to(id).map(|mut p| {
                p.insert(0, i);
                p
            })
        })
    }

    /// `winframe_remove`: the frame of window `id` goes and the frame `to` (a child of the same parent) gets its room.
    pub fn remove(&mut self, cx: &FrameCtx, path: &[usize], to: usize) {
        let right_top = true;
        let (parent_path, i) = (&path[..path.len() - 1], path[path.len() - 1]);
        let right = self.is_right(parent_path);
        let _ = right_top;
        let parent = self.at(parent_path);
        let (gone_w, gone_h) = (parent.kids[i].w, parent.kids[i].h);
        let n = parent.kids.len();
        // A frame with a fixed size keeps it when it can (9.2.1174); the width asks `frame_fixed_height` too, as Neovim does.
        let wf = !parent.kids[to].fixed_height(cx);
        if parent.row {
            let nw = parent.kids[to].w + gone_w;
            parent.kids[to].new_width(cx, nw, to == i + 1, wf, right && to + 1 == n);
        } else {
            let nh = parent.kids[to].h + gone_h;
            parent.kids[to].new_height(cx, nh, to == i + 1, wf);
        }
        parent.kids.remove(i);
        if parent.row {
            parent.w = parent.kids.iter().map(|k| k.w).sum();
        } else {
            parent.h = parent.kids.iter().map(|k| k.h).sum();
        }
    }

    /// The room check of `win_split_ins`: whether the window at `path` can be split side by side (`vertical`) or one above the other.
    /// `need_status` is the status row a single window gets then; with `ea` ('equalalways') all the windows can give room.
    pub fn split_room(
        &mut self,
        cx: &FrameCtx,
        path: &[usize],
        vertical: bool,
        ea: bool,
        need_status: isize,
        room: isize,
    ) -> (bool, isize, isize) {
        let nowin = cx.nowin();
        let cx = &nowin;
        let right = self.is_right(path);
        let (top_w, top_h) = (self.w, self.h);
        let own = self.at(path).clone();
        let (mut min, available, needed);
        if vertical {
            let wmw1 = cx.wmw.max(1);
            min = own.min_width(cx, right);
            let avail = if ea {
                // The frames next to it in the rows it is in.
                let mut f: &Frame = self;
                for (d, &i) in path.iter().enumerate() {
                    if f.row {
                        let n = f.kids.len();
                        let r = self.is_right(&path[..d]);
                        for (j, k) in f.kids.iter().enumerate() {
                            if j != i {
                                min += k.min_width(cx, r && j + 1 == n);
                            }
                        }
                    }
                    f = &f.kids[i];
                }
                top_w
            } else {
                own.w
            };
            (available, needed) = (avail, wmw1 + 1 + min + room);
        } else {
            let wmh1 = cx.wmh.max(1) + own.wb;
            min = own.min_height(cx) + need_status;
            let avail = if ea {
                let mut f: &Frame = self;
                for &i in path {
                    if !f.row {
                        for (j, k) in f.kids.iter().enumerate() {
                            if j != i {
                                min += k.min_height(cx);
                            }
                        }
                    }
                    f = &f.kids[i];
                }
                top_h
            } else {
                own.h
            };
            // `cmdheight` 0: the last window needs its status row.
            (available, needed) = (
                avail,
                wmh1 + 1 + min + room + isize::from(cx.cmdheight.get() < 1),
            );
        }
        (available >= needed, available, min)
    }

    /// The windows of the frames as areas, from `(x, y)`.
    pub fn rects(&self, x: usize, y: usize, right: bool, out: &mut Vec<(usize, Rect)>) {
        if let Some(id) = self.win {
            out.push((
                id,
                Rect {
                    x,
                    y,
                    w: (self.w - isize::from(!right)).max(1) as usize,
                    h: self.h.max(0) as usize,
                },
            ));
            return;
        }
        let (mut x, mut y) = (x, y);
        let n = self.kids.len();
        for (i, k) in self.kids.iter().enumerate() {
            k.rects(x, y, right && (!self.row || i + 1 == n), out);
            if self.row {
                x += k.w.max(0) as usize;
            } else {
                y += k.h.max(0) as usize;
            }
        }
    }

    /// The frame that gets the room of the one at `path` (`winframe_remove`): `to`, unless it has a fixed size and a frame next to it
    /// has not, then the nearest such frame.
    pub fn remove_target(&mut self, cx: &FrameCtx, path: &[usize], to: usize) -> usize {
        let (parent_path, i) = (&path[..path.len() - 1], path[path.len() - 1]);
        let parent = self.at(parent_path);
        let row = parent.row;
        let fixed_to = parent.kids[to]
            .win
            .is_some_and(|w| if row { (cx.wfw)(w) } else { (cx.wfh)(w) });
        if !fixed_to {
            return to;
        }
        let (mut before, mut after) = (
            i.checked_sub(1),
            (i + 1 < parent.kids.len()).then_some(i + 1),
        );
        while before.is_some() || after.is_some() {
            if let Some(b) = before {
                let k = &parent.kids[b];
                if !(if row {
                    k.fixed_width(cx)
                } else {
                    k.fixed_height(cx)
                }) {
                    return b;
                }
                before = b.checked_sub(1);
            }
            if let Some(a) = after {
                let k = &parent.kids[a];
                if k.win
                    .is_some_and(|w| !(if row { (cx.wfw)(w) } else { (cx.wfh)(w) }))
                {
                    return a;
                }
                after = (a + 1 < parent.kids.len()).then_some(a + 1);
            }
        }
        to
    }

    /// `frame_add_height`: the frame at `path` is `n` rows higher (lower when negative) and so are the frames that hold it.
    fn add_height(&mut self, cx: &FrameCtx, path: &[usize], n: isize) {
        let h = self.at(path).h + n;
        self.at(path).new_height(cx, h, false, false);
        for len in (0..path.len()).rev() {
            self.at(&path[..len]).h += n;
        }
    }

    /// `command_height`: 'cmdheight' went from `old` to `new`; the bottom frame that spans the screen gives its rows (the one above it
    /// when it has not got enough) or gets them. False when there is no room.
    pub fn command_height(&mut self, cx: &FrameCtx, old: isize, new: isize) -> (bool, isize) {
        // The bottom frame with the width of the screen.
        let mut path = Vec::new();
        let mut f: &Frame = self;
        while !f.kids.is_empty() {
            path.push(f.kids.len() - 1);
            f = f.kids.last().expect("a frame has kids");
        }
        while !path.is_empty() && self.at(&path).w != cx.columns {
            path.pop();
        }
        // Not the height of a window with 'winfixheight' while there is another one above.
        while path.last().is_some_and(|&i| i > 0) {
            let f = self.at(&path);
            if f.win.is_some_and(|w| (cx.wfh)(w)) {
                *path.last_mut().expect("a path") -= 1;
            } else {
                break;
            }
        }
        let mut old = old;
        let mut cur = Some(path);
        while new > old {
            let Some(p) = cur.clone() else {
                return (false, old);
            };
            let h = (new - old).min(self.at(&p).h - self.at(&p).min_height(cx));
            self.add_height(cx, &p, -h);
            old += h;
            cur = match p.last() {
                Some(&i) if i > 0 => {
                    let mut q = p.clone();
                    *q.last_mut().expect("a path") -= 1;
                    Some(q)
                }
                _ => None,
            };
        }
        if new < old
            && let Some(p) = cur
        {
            self.add_height(cx, &p, old - new);
        }
        (true, new)
    }

    /// `shell_new_rows` and `shell_new_columns`: the screen is `w` x `h` now; the bottom frames and the rightmost ones give or get the
    /// room, those with a fixed size last.
    pub fn screen_size(&mut self, cx: &FrameCtx, w: isize, h: isize) {
        self.new_height(cx, h, false, true);
        self.new_width(cx, w, false, true, true);
    }
}
