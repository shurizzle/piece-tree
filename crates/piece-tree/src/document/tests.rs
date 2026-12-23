use std::mem;

use super::*;

fn output(doc: &Document) -> Vec<u8> {
    let mut out = Vec::new();
    doc.write_to(&mut out).unwrap();
    assert_eq!(
        doc.to_string().as_bytes(),
        out,
        "Display writes what write_to writes"
    );
    out
}

#[test]
fn eol_round_trip() {
    for eol in [LineEnding::Lf, LineEnding::Cr, LineEnding::CrLf] {
        let s = ["one", "", "two é", "three", ""].join(eol.as_str());
        let doc = Document::new(&s);
        assert_eq!(doc.eol(), eol);
        assert_eq!(doc.text().line_count(), 5);
        assert_eq!(output(&doc), s.as_bytes());
    }
}

#[test]
fn converts_eol_on_output() {
    let mut doc = Document::new("a\nb\n");
    doc.set_eol(LineEnding::CrLf);
    assert_eq!(output(&doc), b"a\r\nb\r\n");
}

#[test]
fn swap_text_shows_another_text_without_a_version() {
    let mut doc = Document::new("one\ntwo");
    doc.insert(0, "x");
    let (seq, len) = (doc.seq(), doc.history_len());
    let old = doc.swap_text(Text::from("other"));
    assert_eq!(doc.text().to_string(), "other");
    assert_eq!((doc.seq(), doc.history_len()), (seq, len));
    let shown = doc.swap_text(old.clone());
    assert_eq!(shown.to_string(), "other");
    assert!(doc.text().ptr_eq(&old));
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "one\ntwo");
}

#[test]
fn undo_redo_restore_exact_versions() {
    let mut doc = Document::new("hello world");
    let v0 = doc.text().clone();
    doc.insert(5, ",");
    let v1 = doc.text().clone();
    doc.delete(0..1);
    assert_eq!(doc.text().to_string(), "ello, world");

    assert!(doc.undo());
    assert!(doc.text().ptr_eq(&v1));
    assert!(doc.undo());
    assert!(doc.text().ptr_eq(&v0));
    assert!(!doc.undo());

    assert!(doc.redo());
    assert!(doc.text().ptr_eq(&v1));
    doc.insert(0, "!");
    assert!(!doc.redo(), "new edit clears redo");
}

#[test]
fn load_detects_and_normalizes() {
    let doc = Document::new("a\r\nb\r\n");
    assert_eq!(doc.eol(), LineEnding::CrLf);
    assert_eq!(doc.text().to_string(), "a\nb\n");
    let doc = Document::new("");
    assert_eq!((doc.eol(), doc.text().is_empty()), (LineEnding::Lf, true));
    assert!(output(&doc).is_empty());
}

#[test]
fn from_string_matches_new() {
    for s in ["a\r\nb\r\n", "x\ry", "", "plain\n"] {
        let (a, b) = (Document::new(s), Document::from_string(s.to_string()));
        assert_eq!(
            (a.eol(), a.text().to_string()),
            (b.eol(), b.text().to_string())
        );
    }
}

#[test]
fn set_eol_changes_output_only() {
    let mut doc = Document::new("a\nb");
    let before = doc.text().clone();
    for (eol, bytes) in [
        (LineEnding::Cr, &b"a\rb"[..]),
        (LineEnding::CrLf, b"a\r\nb"),
        (LineEnding::Lf, b"a\nb"),
    ] {
        doc.set_eol(eol);
        assert_eq!(doc.eol(), eol);
        assert_eq!(output(&doc), bytes);
    }
    assert!(doc.text().ptr_eq(&before));
    assert!(!doc.undo(), "set_eol is not an undo step");
}

#[test]
fn output_conversion_across_piece_boundaries() {
    // Newlines at the start, middle and end of pieces.
    let mut doc = Document::new("\nmid\n");
    doc.insert(0, "start\n");
    doc.insert(doc.text().len(), "end");
    doc.insert(6, "\n");
    let model = doc.text().to_string();
    assert!(doc.text().chunks().count() >= 4);
    for eol in [LineEnding::Cr, LineEnding::CrLf] {
        doc.set_eol(eol);
        assert_eq!(output(&doc), model.replace('\n', eol.as_str()).as_bytes());
    }
}

#[test]
fn cr_and_lf_inserted_separately_are_two_breaks() {
    let mut doc = Document::new("ab");
    doc.insert(1, "\r");
    doc.insert(2, "\n");
    assert_eq!(doc.text().line_count(), 3);
}

/// Writer failing on the `n`-th call to `write`.
struct FailAt(usize);

impl Write for FailAt {
    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        if self.0 == 0 {
            return Err(io::Error::other("disk full"));
        }
        self.0 -= 1;
        Ok(buf.len())
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

#[test]
fn is_send_sync() {
    fn assert<T: Send + Sync>() {}
    assert::<Document>();
}

#[test]
fn write_errors_propagate() {
    for eol in [LineEnding::Lf, LineEnding::Cr, LineEnding::CrLf] {
        let mut doc = Document::new("a\nb");
        doc.set_eol(eol);
        // Non-LF output writes "a", eol, "b": fail at each of them.
        let writes = if eol == LineEnding::Lf { 1 } else { 3 };
        for n in 0..writes {
            let err = doc.write_to(FailAt(n)).unwrap_err();
            assert_eq!(err.to_string(), "disk full");
        }
        let mut ok = FailAt(writes);
        assert!(doc.write_to(&mut ok).is_ok());
        assert!(ok.flush().is_ok());
    }
}

const UNDO_REDO_STEPS: usize = 2000;

#[test]
#[cfg_attr(
    miri,
    ignore = "history bookkeeping, no unsafe: the Text edits it makes are covered by the text and tree differentials"
)]
fn undo_redo_differential() {
    let mut rng = crate::test_util::Rng(99);
    let mut doc = Document::new("");
    let (mut cur, mut undo, mut redo) = (String::new(), Vec::<String>::new(), Vec::<String>::new());
    for _ in 0..UNDO_REDO_STEPS {
        match rng.below(10) {
            0..=1 => {
                let expected = undo
                    .pop()
                    .map(|prev| redo.push(mem::replace(&mut cur, prev)));
                assert_eq!(doc.undo(), expected.is_some());
            }
            2 => {
                let expected = redo
                    .pop()
                    .map(|next| undo.push(mem::replace(&mut cur, next)));
                assert_eq!(doc.redo(), expected.is_some());
            }
            3..=5 if !cur.is_empty() => {
                let r = rng.range(&cur);
                let mut next = cur.clone();
                next.replace_range(r.clone(), "");
                doc.delete(r);
                if next != cur {
                    undo.push(mem::replace(&mut cur, next));
                    redo.clear();
                }
            }
            _ => {
                let off = rng.boundary(&cur);
                let s = rng.text(3);
                let mut next = cur.clone();
                next.insert_str(off, &s);
                doc.insert(off, &s);
                undo.push(mem::replace(&mut cur, next));
                redo.clear();
            }
        }
        assert_eq!(doc.text().to_string(), cur);
    }
}

#[test]
fn noop_edit_is_not_an_undo_step() {
    let mut doc = Document::new("x");
    doc.insert(0, "");
    doc.delete(1..1);
    assert!(!doc.undo());
}

/// Checks that `edits` turn `prev` into `cur`: replaced ranges get placeholders of the new
/// length, so the result must have `cur`'s length and agree with it outside the placeholders.
fn assert_edits(prev: &str, cur: &str, edits: &[Edit]) {
    let mut w: Vec<Option<u8>> = prev.bytes().map(Some).collect();
    for e in edits {
        assert!(
            e.start + e.old_len <= w.len(),
            "edit {e:?} out of {} bytes",
            w.len()
        );
        w.splice(
            e.start..e.start + e.old_len,
            std::iter::repeat_n(None, e.new_len),
        );
    }
    assert_eq!(w.len(), cur.len(), "{prev:?} -> {cur:?} by {edits:?}");
    for (i, (b, c)) in w.iter().zip(cur.bytes()).enumerate() {
        assert!(
            b.is_none_or(|b| b == c),
            "byte {i}: {prev:?} -> {cur:?} by {edits:?}"
        );
    }
}

/// Model of the history tree: (text, parent, redo child).
struct Model {
    states: Vec<(String, usize, Option<usize>)>,
    cur: usize,
}

impl Model {
    fn path_goto(&mut self, target: usize) {
        let (mut up, mut down) = (self.cur, target);
        while up != down {
            if up > down {
                let p = self.states[up].1;
                self.states[p].2 = Some(up);
                up = p;
            } else {
                let p = self.states[down].1;
                self.states[p].2 = Some(down);
                down = p;
            }
        }
        self.cur = target;
    }
}

const TREE_STEPS: usize = 600;

#[test]
#[cfg_attr(
    miri,
    ignore = "history bookkeeping, no unsafe: the Text edits it makes are covered by the text and tree differentials"
)]
fn history_tree_differential() {
    let mut rng = crate::test_util::Rng(7);
    let mut doc = Document::new("ab\ncd");
    let mut m = Model {
        states: vec![("ab\ncd".into(), 0, None)],
        cur: 0,
    };
    // Model group: open depth, and the state it writes into.
    let (mut depth, mut target): (usize, Option<usize>) = (0, None);
    for step in 0..TREE_STEPS {
        let prev = doc.text().to_string();
        let moved = match rng.below(14) {
            0 => {
                assert_eq!(doc.undo(), m.cur != 0, "step {step}");
                true
            }
            1 => {
                assert_eq!(doc.redo(), m.states[m.cur].2.is_some(), "step {step}");
                true
            }
            2 => {
                let n = rng.below(4);
                assert_eq!(doc.earlier(n), n > 0 && m.cur > 0);
                true
            }
            3 => {
                let n = rng.below(4);
                assert_eq!(doc.later(n), n > 0 && m.cur + 1 < m.states.len());
                true
            }
            4 => {
                let t = rng.below(m.states.len() + 2);
                assert_eq!(doc.goto(t), t.min(m.states.len() - 1) != m.cur);
                true
            }
            5 => {
                doc.begin_group();
                if depth == 0 {
                    target = None;
                }
                depth += 1;
                false
            }
            6 => {
                depth = depth.saturating_sub(1);
                let made = depth == 0 && target.is_some();
                if depth == 0 {
                    target = None;
                }
                assert_eq!(doc.end_group(), made, "step {step}");
                false
            }
            _ => {
                let mut next = prev.clone();
                match rng.below(3) {
                    0 if !prev.is_empty() => {
                        let r = rng.range(&prev);
                        next.replace_range(r.clone(), "");
                        doc.delete(r);
                    }
                    1 if !prev.is_empty() => {
                        let r = rng.range(&prev);
                        let s = rng.text(2);
                        next.replace_range(r.clone(), &s);
                        doc.splice(r, &s);
                    }
                    _ => {
                        let off = rng.boundary(&prev);
                        let s = rng.text(2);
                        next.insert_str(off, &s);
                        doc.insert(off, &s);
                    }
                }
                if next != prev {
                    if depth > 0 && target == Some(m.cur) {
                        m.states[m.cur].0 = next;
                    } else {
                        let id = m.states.len();
                        m.states[m.cur].2 = Some(id);
                        m.states.push((next, m.cur, None));
                        m.cur = id;
                        if depth > 0 {
                            target = Some(id);
                        }
                    }
                }
                false
            }
        };
        if moved {
            // Every history call closes the groups, even when it does not move.
            (depth, target) = (0, None);
            if doc.seq() != m.cur {
                m.path_goto(doc.seq());
            }
        }
        let cur = &m.states[m.cur].0;
        assert_eq!(doc.text().to_string(), *cur, "step {step}");
        assert_edits(&prev, cur, doc.last_edits());
        assert_eq!(
            (doc.seq(), doc.history_len()),
            (m.cur, m.states.len()),
            "step {step}"
        );
    }
}

#[test]
fn groups_make_one_step() {
    let mut doc = Document::new("");
    doc.group(|d| {
        d.insert(0, "ab");
        d.group(|d| d.insert(2, "c"));
        d.delete(0..1);
    });
    assert_eq!((doc.text().to_string().as_str(), doc.seq()), ("bc", 1));
    assert!(
        doc.last_edits().is_empty(),
        "end_group itself changes nothing"
    );
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "");
    assert_eq!(
        doc.last_edits(),
        [
            Edit {
                start: 0,
                old_len: 0,
                new_len: 1
            },
            Edit {
                start: 2,
                old_len: 1,
                new_len: 0
            },
            Edit {
                start: 0,
                old_len: 2,
                new_len: 0
            }
        ]
    );
    // An empty group makes nothing; an undo inside a group closes it.
    doc.begin_group();
    assert!(!doc.end_group());
    doc.begin_group();
    doc.insert(0, "x");
    assert!(doc.undo());
    doc.insert(0, "y");
    assert!(!doc.end_group(), "the undo closed the group");
    assert_eq!(doc.history_len(), 4);
    assert!(!doc.end_group(), "unbalanced end_group is harmless");
}

#[test]
fn typing_in_a_group_edits_in_place() {
    let mut doc = Document::new("ab");
    let before = doc.text().clone();
    doc.begin_group();
    // The first key copies (the open version is shared with `before`), the rest are in place.
    for (i, c) in "xyz".chars().enumerate() {
        doc.insert(2 + i, &c.to_string());
        assert_eq!(
            doc.last_edits(),
            [Edit {
                start: 2 + i,
                old_len: 0,
                new_len: 1
            }]
        );
    }
    doc.insert(5, "");
    assert!(
        doc.last_edits().is_empty(),
        "nothing inserted, nothing logged"
    );
    let held = doc.text().clone();
    doc.insert(5, "!");
    assert_eq!(
        (doc.text().to_string().as_str(), held.to_string().as_str()),
        ("abxyz!", "abxyz")
    );
    assert!(doc.end_group());
    assert_eq!((doc.seq(), before.to_string().as_str()), (1, "ab"));
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "ab");
    assert_eq!(
        doc.last_edits().len(),
        4,
        "the group's four edits, undone together"
    );
    assert!(doc.redo());
    assert_eq!(doc.text().to_string(), "abxyz!");
}

#[test]
fn deleting_and_replacing_in_a_group_edit_in_place() {
    let mut doc = Document::new("one two three four");
    let before = doc.text().clone();
    doc.begin_group();
    doc.delete(0..4);
    assert_eq!(
        doc.last_edits(),
        [Edit {
            start: 0,
            old_len: 4,
            new_len: 0
        }]
    );
    doc.delete(3..3);
    assert!(doc.last_edits().is_empty(), "an empty range is not an edit");
    let held = doc.text().clone();
    doc.splice(0..3, "2");
    assert_eq!(
        doc.last_edits(),
        [Edit {
            start: 0,
            old_len: 3,
            new_len: 1
        }]
    );
    doc.splice(0..1, "2");
    assert!(doc.last_edits().is_empty(), "same content: nothing to do");
    doc.insert(1, "!");
    doc.delete(doc.text().len() - 4..doc.text().len());
    assert_eq!(
        (doc.text().to_string().as_str(), held.to_string().as_str()),
        ("2! three ", "two three four")
    );
    assert!(doc.end_group());
    assert_eq!(
        (doc.seq(), before.to_string().as_str()),
        (1, "one two three four")
    );
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "one two three four");
    assert!(doc.redo());
    assert_eq!(doc.text().to_string(), "2! three ");
}

#[test]
fn branches_survive_and_redo_follows_the_last_visit() {
    let mut doc = Document::new("");
    doc.insert(0, "a"); // 1
    doc.undo();
    doc.insert(0, "b"); // 2, a sibling of 1
    assert!(doc.undo());
    assert!(doc.redo());
    assert_eq!(doc.text().to_string(), "b");
    assert!(doc.earlier(1));
    assert_eq!(doc.text().to_string(), "a");
    assert_eq!(
        doc.last_edits(),
        [
            Edit {
                start: 0,
                old_len: 1,
                new_len: 0
            },
            Edit {
                start: 0,
                old_len: 0,
                new_len: 1
            }
        ]
    );
    assert!(doc.undo() && doc.redo());
    assert_eq!(
        doc.text().to_string(),
        "a",
        "redo goes back where undo came from"
    );
    assert!(doc.later(5) && !doc.later(1));
    assert_eq!(doc.seq(), 2);
    assert!(!doc.goto(9) && doc.goto(0) && !doc.earlier(3));
    assert!(!doc.redo() || doc.text().to_string() == "b");
}

#[test]
fn time_travel() {
    let mut doc = Document::new("");
    for (i, s) in ["a", "b", "c"].into_iter().enumerate() {
        doc.insert(i, s);
    }
    let base = doc.states[0].time;
    for (i, st) in doc.states.iter_mut().enumerate() {
        st.time = base + Duration::from_secs(10 * i as u64);
    }
    assert!(doc.earlier_time(Duration::from_secs(15)));
    assert_eq!(doc.seq(), 1);
    assert!(!doc.earlier_time(Duration::from_secs(1000)) || doc.seq() == 0);
    assert_eq!(doc.seq(), 0);
    assert!(doc.later_time(Duration::from_secs(20)));
    assert_eq!(doc.seq(), 2);
    assert!(doc.later_time(Duration::from_secs(1000)));
    assert_eq!(doc.seq(), 3);
    assert!(!doc.later_time(Duration::ZERO));
}

#[test]
fn splice_and_edit_mapping() {
    let mut doc = Document::new("hello world");
    doc.splice(0..5, "bye");
    assert_eq!(doc.text().to_string(), "bye world");
    assert_eq!(
        doc.last_edits(),
        [Edit {
            start: 0,
            old_len: 5,
            new_len: 3
        }]
    );
    doc.splice(0..3, "bye");
    assert!(
        doc.last_edits().is_empty() && doc.seq() == 1,
        "same content is not a change"
    );
    let e = Edit {
        start: 4,
        old_len: 2,
        new_len: 5,
    };
    assert_eq!(
        (e.map(3), e.map(4), e.map(5), e.map(6), e.map(9)),
        (3, 4, 4, 9, 12)
    );
    let ins = Edit {
        start: 2,
        old_len: 0,
        new_len: 3,
    };
    assert_eq!((ins.map(1), ins.map(2)), (1, 5));
    assert_eq!(map_offset(&[e, ins], 9), 15);
    assert_eq!(e.inverse().inverse(), e);
}

#[test]
#[cfg_attr(miri, ignore = "regex engine logic, no unsafe")]
fn replace_matching_logs_one_edit_per_match() {
    let mut doc = Document::new("a1 b22 c333");
    let prev = doc.text().to_string();
    let re = Regex::new(r"\d+").unwrap();
    assert_eq!(doc.replace_matching(&re, "<$0>", |m| m.start != 4), 2);
    assert_eq!(doc.text().to_string(), "a<1> b22 c<333>");
    assert_eq!(
        doc.last_edits(),
        [
            Edit {
                start: 1,
                old_len: 1,
                new_len: 3
            },
            Edit {
                start: 10,
                old_len: 3,
                new_len: 5
            }
        ]
    );
    assert_edits(&prev, "a<1> b22 c<333>", doc.last_edits());
    assert_eq!(doc.replace_all(&Regex::new("z").unwrap(), "y"), 0);
    assert!(doc.last_edits().is_empty());
}

#[test]
fn apply_edits_is_one_version_with_one_edit_per_change() {
    let mut doc = Document::new("one two three four five six");
    let prev = doc.text().to_string();
    let versions = doc.history_len();
    // Replace, delete, insert (twice at one offset) and a no-op in one batch, given in original offsets.
    let edits = [
        (0..3, "1"),
        (4..8, ""),
        (8..8, "<"),
        (8..8, ">"),
        (14..14, ""),
        (19..23, "4\r\n"),
    ];
    doc.apply_edits(&edits);
    let cur = "1 <>three four 4\n six";
    assert_eq!(doc.text().to_string(), cur);
    assert_eq!(doc.history_len(), versions + 1, "one version");
    // The no-op edit is left out; every start is in the text left by the previous edits.
    assert_eq!(
        doc.last_edits(),
        [
            Edit {
                start: 0,
                old_len: 3,
                new_len: 1
            },
            Edit {
                start: 2,
                old_len: 4,
                new_len: 0
            },
            Edit {
                start: 2,
                old_len: 0,
                new_len: 1
            },
            Edit {
                start: 3,
                old_len: 0,
                new_len: 1
            },
            Edit {
                start: 15,
                old_len: 4,
                new_len: 2
            },
        ]
    );
    assert_edits(&prev, cur, doc.last_edits());
    // One undo step goes back to the previous text, one redo forward again.
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), prev);
    assert!(doc.redo());
    assert_eq!(doc.text().to_string(), cur);
}

#[test]
fn apply_edits_without_effect_makes_no_version() {
    let mut doc = Document::new("abc");
    doc.insert(3, "d");
    let versions = doc.history_len();
    doc.apply_edits(&[]);
    assert!(doc.last_edits().is_empty());
    doc.apply_edits(&[(1..1, ""), (2..2, "")]);
    assert!(doc.last_edits().is_empty());
    assert_eq!(
        (doc.history_len(), doc.text().to_string()),
        (versions, "abcd".to_string())
    );
}

#[test]
fn apply_edits_joins_an_open_group() {
    let mut doc = Document::new("abc");
    let versions = doc.history_len();
    doc.group(|d| {
        d.insert(0, "x");
        d.apply_edits(&[(1..2, "B"), (3..3, "!")]);
    });
    // The insert at 3 is in the original "xabc": before the `c`.
    assert_eq!(doc.text().to_string(), "xBb!c");
    assert_eq!(doc.history_len(), versions + 1, "one group, one version");
}

#[test]
fn versions_describe_the_tree() {
    let mut doc = Document::new("");
    doc.insert(0, "a"); // 1
    doc.insert(1, "b"); // 2
    doc.undo();
    doc.splice(0..1, "xy"); // 3, sibling of 2
    let v: Vec<_> = doc
        .versions()
        .map(|v| (v.seq, v.parent, v.edits, v.leaf))
        .collect();
    assert_eq!(
        v,
        [
            (0, 0, 0, false),
            (1, 0, 1, false),
            (2, 1, 1, true),
            (3, 1, 1, true)
        ]
    );
    assert!(doc.versions().all(|v| v.time >= doc.states[0].time));
}

#[test]
fn compact_keeps_text_and_history() {
    let mut doc = Document::new("abc");
    for (i, s) in ["1", "2", "3"].iter().enumerate() {
        doc.insert(i * 2 + 1, s);
    }
    let before = doc.text().to_string();
    let pieces = doc.text().piece_count();
    doc.insert(0, "z");
    doc.undo();
    doc.compact(1 << 20);
    assert!(doc.last_edits().is_empty());
    assert_eq!(
        (doc.text().to_string(), doc.text().piece_count()),
        (before.clone(), 1)
    );
    assert!(pieces > 1);
    crate::tree::check(doc.text().root());
    assert!(doc.undo());
    assert_edits(
        &doc.text().to_string(),
        &before,
        &doc.last_edits()
            .iter()
            .rev()
            .map(|e| e.inverse())
            .collect::<Vec<_>>(),
    );
    assert!(doc.redo() && doc.redo());
    assert_eq!(doc.text().to_string(), format!("z{before}"));
}

/// `drop_history_before` keeps exactly the subtree of the version, renumbered, with working
/// moves between the kept versions.
#[test]
fn drop_history_keeps_the_subtree() {
    let mut doc = Document::new("r");
    doc.insert(1, "a"); // 1: ra
    doc.insert(2, "b"); // 2: rab
    doc.undo();
    doc.insert(2, "c"); // 3: rac
    doc.insert(3, "d"); // 4: racd
    doc.goto(2);
    doc.insert(3, "e"); // 5: rabe
    doc.goto(4);
    assert!(!doc.drop_history_before(9));
    // The current version (4) is not made from 2.
    assert!(!doc.drop_history_before(2));
    assert_eq!(doc.history_len(), 6);
    doc.begin_group();
    assert!(doc.drop_history_before(3));
    assert!(doc.last_edits().is_empty());
    // Kept: 3 (now 0) and 4 (now 1).
    assert_eq!(
        (
            doc.history_len(),
            doc.seq(),
            doc.text().to_string().as_str()
        ),
        (2, 1, "racd")
    );
    let v: Vec<_> = doc
        .versions()
        .map(|v| (v.seq, v.parent, v.edits, v.leaf))
        .collect();
    assert_eq!(v, [(0, 0, 0, false), (1, 0, 1, true)]);
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "rac");
    assert_edits("racd", "rac", doc.last_edits());
    assert!(!doc.undo());
    assert!(doc.redo());
    assert_eq!(doc.text().to_string(), "racd");
    // Groups were closed: this edit is a version of its own.
    doc.insert(0, "x");
    assert_eq!(doc.history_len(), 3);
    // Dropping before the current version leaves only it.
    assert!(doc.drop_history_before(doc.seq()));
    assert_eq!(
        (
            doc.history_len(),
            doc.seq(),
            doc.text().to_string().as_str()
        ),
        (1, 0, "xracd")
    );
    assert!(!doc.undo());
}

#[test]
fn new_version_is_a_step_without_edits() {
    let mut doc = Document::new("ab");
    // Outside a group: a version of its own.
    doc.new_version();
    assert_eq!(
        (
            doc.seq(),
            doc.history_len(),
            doc.text().to_string().as_str()
        ),
        (1, 2, "ab")
    );
    assert!(doc.last_edits().is_empty());
    // Inside a group: the group's edits go into it, and an empty group still has its number.
    doc.begin_group();
    doc.new_version();
    doc.insert(2, "c");
    doc.insert(3, "d");
    assert!(doc.end_group());
    assert_eq!((doc.seq(), doc.text().to_string().as_str()), (2, "abcd"));
    assert!(doc.undo());
    assert_eq!((doc.seq(), doc.text().to_string().as_str()), (1, "ab"));
    assert!(doc.undo() && doc.redo() && doc.redo());
    assert_eq!(doc.text().to_string(), "abcd");
    doc.begin_group();
    doc.new_version();
    assert!(doc.end_group());
    assert_eq!((doc.seq(), doc.history_len()), (3, 4));
}

#[test]
fn a_planned_replacement_is_the_same_as_replacing() {
    let re = Regex::new("a").unwrap();
    let mut planned = Document::new("banana\nand a");
    let mut direct = Document::new("banana\nand a");
    let plan = planned.plan_replace(&re, "xy", 0, |m| m.start != 3);
    assert_eq!(plan.edits().len(), 4);
    assert_eq!(plan.text().to_string(), "bxynanxy\nxynd xy");
    assert_eq!(
        planned.text().to_string(),
        "banana\nand a",
        "planning changes nothing"
    );
    assert_eq!(
        planned.apply_replacement(plan),
        direct.replace_matching(&re, "xy", |m| m.start != 3)
    );
    assert_eq!(planned.text().to_string(), direct.text().to_string());
    assert_eq!(planned.last_edits(), direct.last_edits());
    assert_eq!(
        (planned.seq(), planned.history_len()),
        (direct.seq(), direct.history_len())
    );
}

#[test]
fn a_replacement_can_take_the_line_break_after_the_last_line() {
    let nl = Regex::new("\\n").unwrap();
    // The line break that is not in the text is replaced too: the edit ends at the end of the text.
    let mut doc = Document::new("a\nb");
    let plan = doc.plan_replace_eol(&nl, "-", 0, |_| true);
    assert_eq!(plan.text().to_string(), "a-b-");
    assert_eq!(
        plan.edits(),
        [
            Edit {
                start: 1,
                old_len: 1,
                new_len: 1
            },
            Edit {
                start: 3,
                old_len: 0,
                new_len: 1
            }
        ]
    );
    assert_eq!(doc.apply_replacement(plan), 2);
    assert_eq!(doc.text().to_string(), "a-b-");
    // Emptied by the replacement: the text ends where the match began.
    let mut doc = Document::new("a\nb");
    let plan = doc.plan_replace_eol(&nl, "", 0, |_| true);
    assert_eq!(plan.text().to_string(), "ab");
    doc.apply_replacement(plan);
    assert_eq!(
        (doc.text().to_string(), doc.last_edits().len()),
        ("ab".to_string(), 2)
    );
    // A match that does not reach the end leaves the text without the extra line break.
    let doc = Document::new("a\nb");
    let plan = doc.plan_replace_eol(&nl, "-", 0, |m| m.start == 1);
    assert_eq!(plan.text().to_string(), "a-b");
    // Nothing matches: no edits, the text as it was.
    let plan = doc.plan_replace_eol(&Regex::new("z").unwrap(), "-", 0, |_| true);
    assert_eq!(
        (plan.text().to_string(), plan.edits().len()),
        ("a\nb".to_string(), 0)
    );
    // An empty match after the last line break is not a match of the line break.
    let plan = doc.plan_replace_eol(&Regex::new("(?m)$").unwrap(), "!", 0, |_| true);
    assert_eq!(plan.text().to_string(), "a!\nb!");
}

#[test]
fn replacements_made_from_the_groups_of_each_match() {
    let re = Regex::new("(a)|(b)").unwrap();
    let doc = Document::new("ab\r\nca");
    // Each replacement is the text the function makes, taken as it is (no `$`), its line endings normalized.
    let mut seen = Vec::new();
    let plan = doc.plan_replace_by(
        &re,
        |g| {
            seen.push(g.clone());
            if g[1].is_some() {
                "$1\r\n".into()
            } else {
                String::new()
            }
        },
        0,
        |m| m.start != 4,
    );
    assert_eq!(
        seen,
        [
            vec![Some(0..1), Some(0..1), None],
            vec![Some(1..2), None, Some(1..2)]
        ]
    );
    assert_eq!(plan.text().to_string(), "$1\n\nca");
    assert_eq!(
        plan.edits(),
        [
            Edit {
                start: 0,
                old_len: 1,
                new_len: 3
            },
            Edit {
                start: 3,
                old_len: 1,
                new_len: 0
            }
        ]
    );
    // With the line break after the last line: the groups are in that longer text.
    let nl = Regex::new("(.)\n").unwrap();
    let doc = Document::new("a\nb");
    let plan = doc.plan_replace_eol_by(
        &nl,
        |g| format!("<{}>", g[1].clone().unwrap().start),
        0,
        |_| true,
    );
    assert_eq!(plan.text().to_string(), "<0><2>");
    assert_eq!(
        plan.edits(),
        [
            Edit {
                start: 0,
                old_len: 2,
                new_len: 3
            },
            Edit {
                start: 3,
                old_len: 1,
                new_len: 3
            }
        ]
    );
    // Nothing kept: the text as it was, no edit, and the function is not called.
    // An empty match after the line break is past the end: not one of the text.
    let plan = doc.plan_replace_eol_by(&Regex::new("(?m)$").unwrap(), |_| "!".into(), 0, |_| true);
    assert_eq!(plan.text().to_string(), "a!\nb!");
    let plan = doc.plan_replace_by(&nl, |_| unreachable!("no match is kept"), 0, |_| false);
    assert_eq!(
        (plan.text().to_string(), plan.edits().len()),
        ("a\nb".to_string(), 0)
    );
}

#[test]
fn a_replacement_searched_from_an_offset() {
    // From 0 the match of the first line takes the `b` the second one starts with; from the second line it is the second's.
    let re = Regex::new("b\nb").unwrap();
    let doc = Document::new("ab\nb\nb");
    assert_eq!(
        doc.plan_replace(&re, "X", 0, |_| true).text().to_string(),
        "aX\nb"
    );
    assert_eq!(
        doc.plan_replace(&re, "X", 3, |_| true).text().to_string(),
        "ab\nX"
    );
    assert_eq!(
        doc.plan_replace(&re, "$0", 3, |_| true).text().to_string(),
        "ab\nb\nb"
    );
    assert_eq!(
        doc.plan_replace_by(&re, |_| "X".into(), 3, |_| true)
            .text()
            .to_string(),
        "ab\nX"
    );
    // The text before the offset is seen by `^` and `\b`; with the line break after the last line too.
    let nl = Regex::new("(?m)^b\n").unwrap();
    assert_eq!(
        doc.plan_replace_eol(&nl, "-", 4, |_| true)
            .text()
            .to_string(),
        "ab\nb\n-"
    );
    assert_eq!(
        doc.plan_replace_eol_by(&nl, |_| "-".into(), 4, |_| true)
            .text()
            .to_string(),
        "ab\nb\n-"
    );
}

#[test]
fn a_template_expanded_over_the_groups_of_a_match() {
    let t = Text::from("xa1 b\r\n");
    let re = Regex::new("(?<l>[a-z])(\\d)?(x)?").unwrap();
    let g = t.captures_from(&re, 4).next().unwrap();
    // `$2` took part in no match, `$9` does not exist, `${l}` is by name, `$$` a dollar; line breaks are the text's.
    assert_eq!(
        t.expand_groups(&re, &g, "<$1|$2|$9|${l}|$$>\r\n"),
        "<b|||b|$>\n"
    );
    let g = t.captures_from(&re, 0).next().unwrap();
    assert_eq!(t.expand_groups(&re, &g, "$1$2${nope}"), "x");
}

#[test]
fn the_groups_of_the_matches_from_an_offset() {
    let t = Text::from("xa1 b2");
    let re = Regex::new("\\b([a-z])(\\d)?").unwrap();
    // The text before the offset is seen by `\b`: no match starts inside the word.
    assert_eq!(
        t.captures_from(&re, 2).collect::<Vec<_>>(),
        [vec![Some(4..6), Some(4..5), Some(5..6)]]
    );
    assert_eq!(t.captures_from(&re, 0).count(), 2);
    assert_eq!(t.captures_from(&re, 6).count(), 0);
}

#[test]
#[should_panic(expected = "out of bounds")]
fn the_groups_from_past_the_end_are_refused() {
    let _ = Text::from("a")
        .captures_from(&Regex::new("a").unwrap(), 2)
        .count();
}

#[test]
#[should_panic(expected = "the text changed")]
fn a_stale_replacement_is_refused() {
    let re = Regex::new("a").unwrap();
    let mut doc = Document::new("a");
    let plan = doc.plan_replace(&re, "b", 0, |_| true);
    doc.insert(1, "c");
    doc.apply_replacement(plan);
}

#[test]
fn a_reopened_group_takes_the_next_edits() {
    let mut doc = Document::new("ab");
    assert!(!doc.reopen_group(), "the loaded text is no step to join");
    doc.insert(2, "c");
    doc.insert(3, "d");
    assert_eq!(doc.history_len(), 3);
    assert!(doc.reopen_group());
    doc.insert(4, "e");
    assert_eq!(
        (doc.history_len(), doc.text().to_string().as_str()),
        (3, "abcde")
    );
    assert!(doc.end_group());
    assert!(doc.undo());
    assert_eq!(doc.text().to_string(), "abc");
    assert!(!doc.reopen_group(), "an older version cannot grow");
}
