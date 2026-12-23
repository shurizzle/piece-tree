#!/usr/bin/env python3
"""Records where Neovim puts the cursor for a click on a line with hidden text, as `crates/rim/src/editor/conceal_mouse.cases`.

Usage: python3 -I tools/conceal_mouse_oracle.py crates/rim/src/editor/conceal_mouse.cases
A fresh `nvim` in a pty (24x80) gets the options and window matches of the case, then one SGR left click (press and release at once); F5
writes `getpos('.')`. One case per line, tab separated: options, lines, row, column (0-based, as the terminal reports them), the result
`line,col`; `¦` joins the lists, `\\`, Tab, newline and control chars are escaped as in `visual_oracle.py`. The test
`clicks_on_concealed_text_go_where_neovim_puts_them` replays them. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, json, pty, random, select, signal, tempfile, time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import visual_oracle as V

SETUP = """set nonu noru nosc mouse=a laststatus=0
{opts}
call setline(1, {lines})
noremap <F5> <Cmd>call writefile([string(getpos('.')[1:2])], '{out}')<CR>
"""
PATS = ["alpha", "[aeiou]", "bb*", "gamma", "e[a-z]"]
CH = ["", "X", "·", "+"]
WORDS = ["alpha", "beta", "gamma", "delta", "epsilon", "zeta", "bb", "eagle"]


def run(case):
    out = tempfile.mktemp().replace("%", "")
    script = tempfile.mktemp(suffix=".vim")
    open(script, "w").write(SETUP.format(opts="\n".join(case["o"]), lines=json.dumps(case["l"]), out=out))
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
    row, col = case["m"]
    os.write(fd, ("\x1b[<0;%d;%dM\x1b[<0;%d;%dm" % (col + 1, row + 1, col + 1, row + 1)).encode())
    drain(0.3)
    os.write(fd, b"\x1b[15~")
    drain(0.4)
    res = open(out).read().strip() if os.path.exists(out) else None
    try:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
    except Exception:
        pass
    os.close(fd)
    for f in (out, script):
        if os.path.exists(f):
            os.remove(f)
    return res


def cases():
    rnd = random.Random(181)
    out = []
    for _ in range(120):
        opts = ["set cole=%d" % rnd.choice([1, 2, 3]), "set cocu=" + rnd.choice(["", "n"])]
        for _ in range(rnd.randint(1, 2)):
            opts.append("call matchadd('Conceal', '%s', 10, -1, {'conceal': '%s'})" % (rnd.choice(PATS), rnd.choice(CH)))
        if rnd.random() < 0.3:
            opts.append("set nowrap")
        if rnd.random() < 0.2:
            opts.append("set nu")
        lines = [" ".join(rnd.choice(WORDS) for _ in range(rnd.randint(2, 6))) for _ in range(3)]
        # Row 0 is the first line; the cursor starts on it, so click on the second and third.
        out.append({"o": opts, "l": lines, "m": (rnd.choice([1, 2, 3]), rnd.randint(0, 40))})
    return out


def job(case):
    a = run(case)
    if a is None:
        return None
    b = run(case)
    return dict(case, r=a) if a == b else None


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, cases()) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in r["o"]), "¦".join(V.esc(x) for x in r["l"]), str(r["m"][0]), str(r["m"][1]), r["r"]]) + "\n" for r in res))
    print(len(res))
