use super::*;

#[test]
#[cfg_attr(miri, ignore = "safe logic, no unsafe")]
fn diffopt_parses_as_neovim() {
    let d = parse_diffopt(DEFAULT_DIFFOPT).expect("default");
    assert_eq!(
        d.flags,
        DIFF_INTERNAL | DIFF_FILLER | DIFF_CLOSE_OFF | DIFF_LINEMATCH | DIFF_INLINE_CHAR
    );
    assert_eq!(
        (d.algorithm, d.context, d.foldcolumn, d.linematch_lines),
        (xdiff::INDENT_HEURISTIC, 6, 2, 40)
    );
    assert!(parse_diffopt("horizontal,vertical").is_none());
    assert!(parse_diffopt("context:").is_none());
    assert!(parse_diffopt("algorithm:foo").is_none());
    assert_eq!(parse_diffopt("context:0").map(|d| d.context), Some(1));
    assert_eq!(
        parse_diffopt("inline:char,inline:none").map(|d| d.flags),
        Some(DIFF_INLINE_NONE)
    );
}

#[test]
#[cfg_attr(miri, ignore = "safe logic, no unsafe")]
fn linematch_pairs_the_closest_lines() {
    let a = b"abc\nxyz\n".to_vec();
    let b = b"xyz\n".to_vec();
    // The line of `b` pairs with the second line of `a`: the first step moves `a` alone, the second both.
    assert_eq!(
        linematch::linematch_nbuffers(&[a, b], &[2, 1], false),
        vec![1, 3]
    );
}
