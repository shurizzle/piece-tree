#!/usr/bin/env python3
"""Records what Neovim draws for a Visual area over 'listchars', control chars and Tabs, as `crates/rim/src/editor/visual.cases`.

Usage: python3 -I tools/visual_oracle.py crates/rim/src/editor/visual.cases
Headless Neovim has no UI, so its 'guicursor' shape is not the one of a terminal and the cell of the cursor (and the one past the end of the
line) is drawn differently: each case runs in a fresh `nvim` in a pty (24x80, `TERM=xterm-256color`), gets the keys, then F5 writes what the
window shows (`Win()`: `screenstring()` and `screenattr()` of each cell, the attributes numbered as they come). The test
`a_visual_area_is_drawn_as_neovim_does` runs the same keys in rim. One case per line, four fields separated by a Tab: the options, the lines,
the keys and the rows, each list joined by `¦`; `\\`, Tab, newline and the control chars are escaped (`\\t`, `\\n`, `\\xNN`).
Needs `nvim` 0.13.0.
"""
import os, sys, json, pty, random, select, signal, tempfile, time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import wrap_cases as W

WIN = "\n".join(W.HELP2[:17])  # `Win()`
SETUP = """set nonu noru nosc
{opts}
call setline(1, {lines})
{win}
noremap <F5> <Cmd>call writefile(Win(), '{out}')<CR>
"""


def run(case):
    out = tempfile.mktemp().replace("%", "")
    script = tempfile.mktemp(suffix=".vim")
    open(script, "w").write(SETUP.format(opts="\n".join(case["o"]), lines=json.dumps(case["l"]), win=WIN, out=out))
    pid, fd = pty.fork()
    if pid == 0:
        os.environ["TERM"] = "xterm-256color"
        os.execvp(oracle_nvim.NVIM, ["nvim", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", "-S", script])
    import fcntl, struct, termios
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

    def drain(t):
        end = time.time() + t
        while time.time() < end:
            r, _, _ = select.select([fd], [], [], 0.05)
            if r:
                try:
                    os.read(fd, 65536)
                except OSError:
                    break

    drain(0.8)
    for ch in case["k"]:
        os.write(fd, ch.encode())
        drain(0.05)
    os.write(fd, b"\x1b[15~")
    drain(0.4)
    rows = open(out).read().split("\n")[:-1] if os.path.exists(out) else None
    try:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
    except Exception:
        pass
    os.close(fd)
    for f in (out, script):
        if os.path.exists(f):
            os.remove(f)
    return rows


def esc(s):
    return "".join("\\\\" if c == "\\" else "\\t" if c == "\t" else "\\n" if c == "\n" else "\\x%02x" % ord(c) if ord(c) < 32 or ord(c) == 127 else c for c in s)


def cases():
    rnd = random.Random(169)
    pool = ["alpha", "beta", "x", "日", " ", " ", "\x01", "\x1b", "é", "gamma", "\x7f"]
    gaps = [" ", "  ", "   ", "\t", "", "\t\t"]
    out = []
    for _ in range(150):
        opts = ["set list"]
        if rnd.random() < 0.85:
            opts.append("set lcs=" + ",".join(rnd.sample(W.LCS_ITEMS, rnd.randint(1, 5))).replace(" ", "\\ ").replace("|", "\\|"))
        opts += rnd.sample(["set nowrap", "set cul", "set rl", "set nu", "set ts=3", "set ts=4", "hi Visual ctermfg=2 ctermbg=4", "hi NonText ctermfg=5", "hi Whitespace ctermbg=3", "hi SpecialKey cterm=bold ctermfg=6"], rnd.randint(0, 4))
        lines = []
        for _ in range(3):
            s = rnd.choice(["", "", " ", "  ", "\t", " \t", "    "])
            while len(s) < rnd.choice([12, 25, 45]):
                s += rnd.choice(pool) + rnd.choice(gaps)
            lines.append(s + rnd.choice(["", "", " ", "\t", "  "]))
        keys = rnd.choice(["v", "V", "\x16"]) + rnd.choice(["j$", "jl", "$", "3l", "2j5l", "l", "j", "5l", "jh", "2j"])
        if rnd.random() < 0.5:
            keys = rnd.choice(["l", "3l", "j", "$", ""]) + keys
        out.append({"o": opts, "l": lines, "k": keys})
    # 'virtualedit': the cells of an area past the end of a line (`win_line` with `coladd`/`getvvcol`).
    hv = ["hi Visual ctermfg=2 ctermbg=4"]
    lc = ["set list", "set lcs=space:·,tab:>-"]
    shapes = [
        (["abc", "abcdef", "ab"], "\x164l2j5l"),
        (["abc", "abcdef", "ab"], "\x164l2j2l"),
        (["abc", "abcdef", "ab"], "\x162l2j5l"),
        (["abc", "abcdef", "ab"], "\x164l2j$"),
        (["abc", "abcdef", "ab"], "$\x16jh"),
        (["", "abcdef", "ab"], "\x162j5l"),
        (["", "abcdef", "ab"], "\x162j$"),
        (["", "abcdef", ""], "\x162j5l"),
        (["a\tb", "abcdef", "ab"], "\x162l2j5l"),
        (["a日b", "abcdef", "ab"], "\x162l2j5l"),
        (["a日b", "abcdef", "ab"], "\x162l2j$"),
        (["abc", "abcdef", "ab"], "v4l"),
        (["abc", "abcdef", "ab"], "vj4l"),
        (["abc", "abcdef", "ab"], "v4lj"),
        (["abc", "abcdef", "ab"], "v$"),
        (["abc", "abcdef", "ab"], "Vj"),
        (["", "abcdef", "ab"], "vj5l"),
        (["a\tb", "abcdef", "ab"], "v2l"),
    ]
    for ve in ("all", "block"):
        for lines, keys in shapes:
            for style in (0, 1, 2):
                opts = hv + ["set ve=" + ve]
                if style != 1:
                    opts += lc + ["set ts=4"]
                if style == 2:
                    opts += ["set nowrap", "set cul"]
                out.append({"o": opts, "l": lines, "k": keys})
    # 'virtualedit': a block past the end wraps over rows with 'breakindent' and 'showbreak'.
    long = "abcdefghij" * 10
    wlines = [
        ["abc", long, "ab"],
        ["a\tb", long, "abcdef"],
        ["", long, "ab"],
        ["abc", long, ""],
    ]
    wkeys = [
        "\x164l2j5l",
        "\x162j$",
        "\x164l2j2l",
        "v4l2j",
        "v$j",
    ]
    wopts = [
        ["set wrap", "set breakindent", "set showbreak=>>"],
        ["set wrap", "set showbreak=>>"],
        ["set wrap", "set breakindent", "set breakindentopt=shift:4", "set showbreak=>>"],
        ["set wrap", "set breakindent"],
    ]
    for ve in ("all", "block"):
        for lines, keys in zip(wlines, wkeys):
            for o in wopts:
                opts = hv + ["set ve=" + ve] + o
                out.append({"o": opts, "l": lines, "k": keys})
    return out


def job(case):
    # Run twice: a case is kept when the two agree (the pty can be slow).
    a = run(case)
    if a is None:
        return None
    b = run(case)
    return dict(case, r=a) if a == b else None


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, cases()) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(esc(x) for x in r["o"]), "¦".join(esc(x) for x in r["l"]), esc(r["k"]), "¦".join(esc(x) for x in r["r"])]) + "\n" for r in res))
    print(len(res))
