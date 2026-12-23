#!/usr/bin/env python3
"""Records what Neovim does with 'autocomplete' as keys are typed, as `crates/rim/src/editor/autocompl.cases`.

Usage: python3 -I tools/autocompl_oracle.py crates/rim/src/editor/autocompl.cases
'autocomplete' starts a completion only when no key waits (`char_avail()`), which `feedkeys()` never gives: each case runs in a fresh
`nvim` in a pty (24x80, `TERM=xterm-256color`) that gets the keys one at a time, each followed by a pause longer than
'autocompletedelay' and by `<C-_>`, mapped to write the state: `mode(1)`, `complete_info()` (mode, selected, the words of the items,
`pum_visible`, `preinserted_text`), the line, the column and the mode row. The test `autocomplete_does_what_neovim_does` runs the same
keys in rim. One case per line, four fields separated by a Tab: the options, the lines, the keys (a list, `¦`) and the states written
(`string()` of the List); `\\`, Tab, newline and the control chars are escaped (`\\t`, `\\n`, `\\xNN`). A case is kept when two runs
agree. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, json, pty, random, select, signal, tempfile, time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
from visual_oracle import esc

# `Dump()`, shared with the test of rim.
DUMP = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "crates", "rim", "src", "editor", "autocompl_dump.vim")).read()
SETUP = """set nonu noru nosc
let g:all = []
{opts}
call setline(1, {lines})
{dump}
noremap <C-_> <Cmd>call Dump()<Bar>call writefile([string(g:all)], '{out}')<CR>
noremap! <C-_> <Cmd>call Dump()<Bar>call writefile([string(g:all)], '{out}')<CR>
"""


def run(case):
    out = tempfile.mktemp().replace("%", "")
    script = tempfile.mktemp(suffix=".vim")
    open(script, "w").write(SETUP.format(opts="\n".join(case["o"]), lines=json.dumps(case["l"]), dump=DUMP, out=out))
    pid, fd = pty.fork()
    if pid == 0:
        os.environ["TERM"] = "xterm-256color"
        os.execvp(oracle_nvim.NVIM, ["nvim", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", "-S", script])
    import fcntl, struct, termios
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

    def drain(t):
        end = time.time() + t
        while time.time() < end:
            r, _, _ = select.select([fd], [], [], 0.02)
            if r:
                try:
                    os.read(fd, 65536)
                except OSError:
                    break

    drain(0.8)
    for k in case["k"]:
        os.write(fd, k.encode())
        drain(0.2)
        os.write(fd, b"\x1f")
        drain(0.12)
    rows = open(out).read().rstrip("\n") if os.path.exists(out) else None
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


TEXTS = [
    ["foobar fizzbuzz fuzzy", "far food fbr", ""],
    ["alpha alps alpine", "beta better", ""],
    ["one two three", "", "  tw"],
    ["Hello hello HELP", "help helping", ""],
    ["foo.bar foo_bar", "x", ""],
]
OPTS = [[], [], ["set cot=menuone"], ["set cot=noselect"], ["set cot=longest"], ["set cot=preinsert"], ["set cot=fuzzy"], ["set cot=longest,menuone"],
        ["set acl=40"], ["set ic"], ["set ic inf"], ["set cot=nearest"], ["set cpt=."], ["setlocal noac"], ["set cot=preinsert,menuone"]]
START = ["A", "o", "Go", "ji", "jA", "cc"]
KEYS = ["f", "o", "a", "l", "p", "h", "e", "t", "w", " ", ".", "x", "\x7f", "\x7f", "\x0e", "\x10", "\x19", "\x05", "\x17", "\x15", "\r", "\x1b"]


def cases():
    rnd = random.Random(201)
    out = []
    for _ in range(260):
        opts = ["set ac"] + rnd.choice(OPTS)
        lines = rnd.choice(TEXTS)
        keys = [rnd.choice(START)]
        for _ in range(rnd.randint(2, 7)):
            k = rnd.choice(KEYS)
            keys.append(k)
            if k == "\x1b":
                break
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
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(esc(x) for x in r["o"]), "¦".join(esc(x) for x in r["l"]), "¦".join(esc(x) for x in r["k"]), esc(r["r"])]) + "\n" for r in res))
    print(len(res))
