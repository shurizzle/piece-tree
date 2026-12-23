//! The parameter strings of terminfo (`cup=\E[%i%p1%d;%p2%dH`) compiled once to a small program, so that using one takes no parsing and no
//! allocation. The `terminfo` crate parses a string each time it expands it, which was as much of a frame that wrote many cells as the
//! drawing. What this does not know (strings and variables) is left to the crate: `compile` gives none and `Caps::format` asks the crate.

use std::io::Write;

#[derive(Clone, Debug, PartialEq, Eq)]
enum Op {
    /// Text as it is.
    Lit(Vec<u8>),
    /// `%p1` to `%p9`: the parameter, by its index.
    Param(usize),
    Const(i32),
    /// `%i`: the first two parameters grow by one.
    Inc,
    /// `%d` and its widths: print the number; `zero` pads with zeros, `width` the least digits.
    Print {
        width: usize,
        zero: bool,
    },
    Char,
    Hex {
        upper: bool,
        width: usize,
    },
    Octal,
    Bin(Bin),
    Not,
    BitNot,
    /// `%t`: pop; when it is zero go to the op.
    IfFalse(usize),
    Jump(usize),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Bin {
    Add,
    Sub,
    Mul,
    Div,
    Mod,
    And,
    Or,
    Xor,
    Eq,
    Gt,
    Lt,
    AndAnd,
    OrOr,
}

/// A compiled string.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Program(Vec<Op>);

struct Cond {
    /// The jumps to patch to the end (`%e`).
    ends: Vec<usize>,
    /// The `%t` that has no `%e` or `%;` yet.
    next: Option<usize>,
}

impl Program {
    /// The program for `s`, none when it has something this does not do (`%s`, variables, `%l`, a conditional left open).
    pub fn compile(s: &[u8]) -> Option<Program> {
        let mut ops: Vec<Op> = Vec::new();
        let mut lit: Vec<u8> = Vec::new();
        let mut conds: Vec<Cond> = Vec::new();
        let mut i = 0;
        macro_rules! flush {
            () => {
                if !lit.is_empty() {
                    ops.push(Op::Lit(std::mem::take(&mut lit)));
                }
            };
        }
        while i < s.len() {
            if s[i] != b'%' {
                lit.push(s[i]);
                i += 1;
                continue;
            }
            i += 1;
            let c = *s.get(i)?;
            i += 1;
            match c {
                b'%' => lit.push(b'%'),
                b'p' => {
                    flush!();
                    let n = *s.get(i)?;
                    i += 1;
                    if !(b'1'..=b'9').contains(&n) {
                        return None;
                    }
                    ops.push(Op::Param(usize::from(n - b'1')));
                }
                b'i' => {
                    flush!();
                    ops.push(Op::Inc);
                }
                b'c' => {
                    flush!();
                    ops.push(Op::Char);
                }
                b'{' => {
                    flush!();
                    let end = s[i..].iter().position(|&b| b == b'}')?;
                    let text = std::str::from_utf8(&s[i..i + end]).ok()?;
                    ops.push(Op::Const(text.parse().ok()?));
                    i += end + 1;
                }
                b'\'' => {
                    flush!();
                    let ch = *s.get(i)?;
                    if *s.get(i + 1)? != b'\'' {
                        return None;
                    }
                    ops.push(Op::Const(i32::from(ch)));
                    i += 2;
                }
                b'+' | b'-' | b'*' | b'/' | b'm' | b'&' | b'|' | b'^' | b'=' | b'>' | b'<'
                | b'A' | b'O' => {
                    flush!();
                    ops.push(Op::Bin(match c {
                        b'+' => Bin::Add,
                        b'-' => Bin::Sub,
                        b'*' => Bin::Mul,
                        b'/' => Bin::Div,
                        b'm' => Bin::Mod,
                        b'&' => Bin::And,
                        b'|' => Bin::Or,
                        b'^' => Bin::Xor,
                        b'=' => Bin::Eq,
                        b'>' => Bin::Gt,
                        b'<' => Bin::Lt,
                        b'A' => Bin::AndAnd,
                        _ => Bin::OrOr,
                    }));
                }
                b'!' => {
                    flush!();
                    ops.push(Op::Not);
                }
                b'~' => {
                    flush!();
                    ops.push(Op::BitNot);
                }
                b'?' => {
                    flush!();
                    conds.push(Cond {
                        ends: Vec::new(),
                        next: None,
                    });
                }
                b't' => {
                    flush!();
                    let cond = conds.last_mut()?;
                    cond.next = Some(ops.len());
                    ops.push(Op::IfFalse(usize::MAX));
                }
                b'e' => {
                    flush!();
                    let cond = conds.last_mut()?;
                    cond.ends.push(ops.len());
                    ops.push(Op::Jump(usize::MAX));
                    // The `%t` before it goes to here when its test fails.
                    if let Some(n) = cond.next.take() {
                        ops[n] = Op::IfFalse(ops.len());
                    }
                }
                b';' => {
                    flush!();
                    let cond = conds.pop()?;
                    let here = ops.len();
                    if let Some(n) = cond.next {
                        ops[n] = Op::IfFalse(here);
                    }
                    for e in cond.ends {
                        ops[e] = Op::Jump(here);
                    }
                }
                // `%d`, `%02d`, `%3d`, `%x`, `%X`, `%o`: the flags and the width first.
                b'0'..=b'9' | b':' | b' ' | b'#' | b'd' | b'x' | b'X' | b'o' => {
                    flush!();
                    let mut zero = false;
                    let mut width = 0usize;
                    let mut ch = c;
                    if ch == b':' {
                        ch = *s.get(i)?;
                        i += 1;
                    }
                    if ch == b'0' {
                        zero = true;
                        ch = *s.get(i)?;
                        i += 1;
                    }
                    while ch.is_ascii_digit() {
                        width = width * 10 + usize::from(ch - b'0');
                        ch = *s.get(i)?;
                        i += 1;
                    }
                    ops.push(match ch {
                        b'd' => Op::Print { width, zero },
                        b'x' => Op::Hex {
                            upper: false,
                            width,
                        },
                        b'X' => Op::Hex { upper: true, width },
                        b'o' => Op::Octal,
                        _ => return None,
                    });
                }
                // `%s`, `%l`, `%P` and `%g` (variables): not done.
                _ => return None,
            }
        }
        flush!();
        conds.is_empty().then_some(Program(ops))
    }

    /// Runs the program with `params` (missing ones are 0), appending to `out`.
    pub fn run(&self, params: &[i32], out: &mut Vec<u8>) {
        let mut p = [0i32; 9];
        for (slot, v) in p.iter_mut().zip(params) {
            *slot = *v;
        }
        let mut stack = [0i32; 16];
        let mut sp = 0usize;
        let mut pc = 0usize;
        macro_rules! pop {
            () => {{
                sp = sp.saturating_sub(1);
                stack[sp]
            }};
        }
        macro_rules! push {
            ($v:expr) => {{
                let v = $v;
                if sp < stack.len() {
                    stack[sp] = v;
                    sp += 1;
                }
            }};
        }
        while let Some(op) = self.0.get(pc) {
            pc += 1;
            match op {
                Op::Lit(b) => out.extend_from_slice(b),
                Op::Param(n) => push!(p[*n]),
                Op::Const(v) => push!(*v),
                Op::Inc => {
                    p[0] += 1;
                    p[1] += 1;
                }
                Op::Print { width, zero } => {
                    let v = pop!();
                    let mut buf = [0u8; 12];
                    let digits = itoa(v, &mut buf);
                    if digits.len() < *width {
                        let pad = if *zero { b'0' } else { b' ' };
                        out.extend(std::iter::repeat_n(pad, width - digits.len()));
                    }
                    out.extend_from_slice(digits);
                }
                Op::Char => out.push(pop!() as u8),
                Op::Hex { upper, width } => {
                    let v = pop!();
                    let _ = if *upper {
                        write!(out, "{v:0width$X}")
                    } else {
                        write!(out, "{v:0width$x}")
                    };
                }
                Op::Octal => {
                    let v = pop!();
                    let _ = write!(out, "{v:o}");
                }
                Op::Bin(b) => {
                    let (y, x) = (pop!(), pop!());
                    push!(match b {
                        Bin::Add => x.wrapping_add(y),
                        Bin::Sub => x.wrapping_sub(y),
                        Bin::Mul => x.wrapping_mul(y),
                        Bin::Div => x.checked_div(y).unwrap_or(0),
                        Bin::Mod => x.checked_rem(y).unwrap_or(0),
                        Bin::And => x & y,
                        Bin::Or => x | y,
                        Bin::Xor => x ^ y,
                        Bin::Eq => i32::from(x == y),
                        Bin::Gt => i32::from(x > y),
                        Bin::Lt => i32::from(x < y),
                        Bin::AndAnd => i32::from(x != 0 && y != 0),
                        Bin::OrOr => i32::from(x != 0 || y != 0),
                    });
                }
                Op::Not => push!(i32::from(pop!() == 0)),
                Op::BitNot => push!(!pop!()),
                Op::IfFalse(to) => {
                    if pop!() == 0 {
                        pc = *to;
                    }
                }
                Op::Jump(to) => pc = *to,
            }
        }
    }
}

/// `v` in decimal, in `buf`.
fn itoa(v: i32, buf: &mut [u8; 12]) -> &[u8] {
    let mut n = i64::from(v).unsigned_abs();
    let mut at = buf.len();
    loop {
        at -= 1;
        buf[at] = b'0' + (n % 10) as u8;
        n /= 10;
        if n == 0 {
            break;
        }
    }
    if v < 0 {
        at -= 1;
        buf[at] = b'-';
    }
    &buf[at..]
}

#[cfg(test)]
mod tests {
    use super::*;
    use terminfo::expand::{Context, Expand, Parameter};

    fn by_crate(s: &[u8], params: &[i32]) -> Vec<u8> {
        let params: Vec<Parameter> = params.iter().map(|&n| Parameter::Number(n)).collect();
        let mut out = Vec::new();
        s.expand(&mut out, &params, &mut Context::default())
            .expect("the crate expands it");
        out
    }

    fn by_program(s: &[u8], params: &[i32]) -> Vec<u8> {
        let mut out = Vec::new();
        Program::compile(s).expect("compiles").run(params, &mut out);
        out
    }

    /// The strings the TUI uses and the ones terminfo entries have, with what the crate gives as the oracle.
    const STRINGS: &[&str] = &[
        "\x1b[%i%p1%d;%p2%dH",
        "\x1b[%p1%dA",
        "\x1b[%i%p1%d;%p2%dr",
        "\x1b[%i%p1%d;%p2%ds",
        "\x1b[38;2;%p1%d;%p2%d;%p3%dm",
        "\x1b[38:2:%p1%d:%p2%d:%p3%dm",
        "\x1b[%?%p1%{8}%<%t3%p1%d%e%p1%{16}%<%t9%p1%{8}%-%d%e38;5;%p1%d%;m",
        "\x1b[%?%p1%{8}%<%t4%p1%d%e%p1%{16}%<%t10%p1%{8}%-%d%e48:5:%p1%d%;m",
        "\x1b[%?%p1%{8}%<%t3%p1%d%e%p1%{16}%<%t9%p1%{8}%-%d%e39%;m",
        "\x1b[%p1%d q",
        "\x1b[4:%p1%dm",
        "100%%\x1b[%p1%02d;%p2%03dm",
        // The `sgr` of xterm: nine parameters, a conditional for each, one nested.
        "%?%p9%t\x1b(0%e\x1b(B%;\x1b[0%?%p6%t;1%;%?%p5%t;2%;%?%p2%t;4%;%?%p1%p3%|%t;7%;%?%p4%t;5%;%?%p7%t;8%;m",
        // An else-if chain.
        "%?%p1%{1}%=%tone%e%p1%{2}%=%ttwo%e%p1%{3}%=%tthree%eother%;!",
        "\x1b[%p1%{255}%&%x;%p1%{5}%*%{3}%m%d;%p2%p1%+%d;%'a'%p1%{16}%m%+%c",
    ];

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn programs_give_what_the_terminfo_crate_does() {
        let mut seen = 0;
        for s in STRINGS {
            for a in [0, 1, 2, 7, 8, 15, 16, 17, 100, 255, 256, 1000] {
                for b in [0, 3, 49, 99, 255] {
                    let params = [a, b, a ^ b, 1, 0, a & 1, 0, b & 1, a & 3];
                    assert_eq!(
                        by_program(s.as_bytes(), &params),
                        by_crate(s.as_bytes(), &params),
                        "{s:?} {params:?}"
                    );
                    seen += 1;
                }
            }
        }
        assert!(seen > 500);
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn what_a_machine_has_is_the_same_either_way() {
        // The strings of the entries of the machine's terminfo database, where there is one: each that compiles gives what the crate does.
        let names = [
            "xterm-256color",
            "xterm",
            "tmux-256color",
            "screen-256color",
            "linux",
            "xterm-kitty",
            "alacritty",
            "wezterm",
            "vt100",
            "rxvt",
        ];
        let mut compared = 0;
        for name in names {
            let Ok(db) = terminfo::Database::from_name(name) else {
                continue;
            };
            for cap in [
                "cup", "csr", "sgr", "setaf", "setab", "smglr", "il", "dl", "ech", "cuf", "cub",
                "cud", "cuu", "hpa", "vpa", "Smulx", "Ss", "setrgbf", "setrgbb",
            ] {
                let Some(terminfo::Value::String(s)) = db.raw(cap) else {
                    continue;
                };
                let Some(prog) = Program::compile(s) else {
                    continue;
                };
                for a in [0, 1, 9, 17, 200] {
                    let params = [a, a + 2, 4, 0, 1, 0, 1, 0, a & 1];
                    let mut out = Vec::new();
                    prog.run(&params, &mut out);
                    // A string with padding (`$<5>`) is the crate's own.
                    if !s.windows(2).any(|w| w == b"$<") {
                        assert_eq!(
                            out,
                            by_crate(s, &params),
                            "{name} {cap} {:?}",
                            String::from_utf8_lossy(s)
                        );
                        compared += 1;
                    }
                }
            }
        }
        // A machine without terminfo has nothing to compare.
        let _ = compared;
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn what_is_not_done_is_left_to_the_crate() {
        for s in [
            "\x1b]12;%p1%s\x07",
            "%Pa%ga%d",
            "%p1%l%d",
            "%?%p1%tx",
            "%p1%t",
            "%e",
            "%;",
            "%p0%d",
            "%{12",
        ] {
            assert!(Program::compile(s.as_bytes()).is_none(), "{s:?}");
        }
        assert!(Program::compile(b"plain\x1b[m").is_some());
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn a_char_is_a_byte() {
        // The crate makes a UTF-8 char of `%c` above 127; terminfo says one byte.
        assert_eq!(by_program(b"%p1%c", &[197]), [197]);
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn logical_not_is_not_what_the_crate_says() {
        // `%!` is 1 for zero and 0 for the rest, as terminfo says (the crate gives 0 for zero).
        assert_eq!(by_program(b"%p1%!%d%p2%!%d", &[0, 5]), b"10");
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn a_width_pads_with_spaces_as_printf_does() {
        // The crate zero-pads `%2d`; terminfo says what `printf` does, and so does Neovim's `terminfo_fmt`.
        assert_eq!(by_program(b"%p1%2d|%p1%3d|%p1%02d", &[7]), b" 7|  7|07");
    }

    #[cfg_attr(miri, ignore = "safe logic of terminfo strings; no unsafe of rim")]
    #[test]
    fn numbers_print_as_the_crate_prints_them() {
        for v in [0, 7, 10, 99, 100, 12345, -1, -123] {
            assert_eq!(by_program(b"%p1%d", &[v]), by_crate(b"%p1%d", &[v]), "{v}");
        }
        assert_eq!(by_program(b"%p1%d", &[]), b"0");
    }
}
