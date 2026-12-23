#!/usr/bin/env python3
"""Records where Neovim puts the cursor for clicks and drags on lines with inline virtual text, as `crates/rim/src/editor/inline_mouse.cases`.

Usage: python3 -I tools/inline_mouse_oracle.py crates/rim/src/editor/inline_mouse.cases [seed]
A fresh `nvim` in a pty (24x80) gets the options, the lines and the inline extmarks of the case, then SGR mouse events (a left press, maybe a
drag and the release); F5 writes `mode()`, `getpos('v')`, `getpos('.')` and the wanted column and the top line with its filler rows (`line('w0')`, `topfill`). One case per line, tab separated: the setup
lines, the buffer lines, the events (`p:row:col`, `d:row:col`, `r:row:col`, 0-based as the terminal reports them, joined by `,`) and the result
`mode;v;.;curswant;mouse line,column,coladd;w0,topfill` (`;alt` after the events: the drag has Alt); `¦` joins the lists, `\\`, Tab, newline and control chars are escaped as in `visual_oracle.py`. The test
`clicks_on_inline_text_go_where_neovim_puts_them` replays them. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, json, pty, random, select, signal, tempfile, time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import visual_oracle as V

SETUP = """set nonu noru nosc nosmd mouse=a laststatus=0
{opts}
call setline(1, {lines})
let ns = nvim_create_namespace('t')
{marks}
redraw!
noremap <F5> <Cmd>call writefile([mode() . ';' . string(getpos('v')[1:2]) . ';' . string(getpos('.')[1:2]) . ';' . getcurpos()[4] . ';' . getmousepos().line . ',' . getmousepos().column . ',' . getmousepos().coladd . ';' . line('w0') . ',' . winsaveview().topfill], '{out}')<CR>
"""
LINES = ["tab\there\tx", "alpha beta gamma delta epsilon zeta eta theta", "日本語 text ünï with wide", "ab cd ef gh", "  indented line", "x", "bbbbbbbbbbbbbbbbbbb"]
CHUNKS = [["x"], ["XY", "Search"], ["long text here", "Directory"], ["→→", "Comment"], ["·", "NonText"], ["日本", "Todo"], ["é"], [" "], ["a\\tb"], ["ZZZZZZ", "Visual"]]


def run(case):
    out = tempfile.mktemp().replace("%", "")
    script = tempfile.mktemp(suffix=".vim")
    open(script, "w").write(SETUP.format(opts="\n".join(case["o"]), lines=json.dumps(case["l"]), marks="\n".join(case["x"]), out=out))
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
    for kind, row, col in case["m"]:
        # Alt makes the drag a block (`mousemodel` extend, `do_mouse`), the code adds 8.
        alt = 8 if case.get("alt") else 0
        code = {"p": (str(alt), "M"), "d": (str(32 + alt), "M"), "r": (str(alt), "m")}[kind]
        os.write(fd, ("\x1b[<%s;%d;%d%s" % (code[0], col + 1, row + 1, code[1])).encode())
        drain(0.15)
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


def mark(rnd, lines):
    row = rnd.randrange(len(lines))
    if rnd.random() < 0.12:
        # Virtual lines: a pointer outside the window scrolls it by filler rows too (`jump_to_mouse`, `w_topfill`).
        vl = ", ".join("[['%s', '%s']]" % (rnd.choice(["vl one", "second virtual line", "·"]), rnd.choice(["Comment", "NonText", "Todo"])) for _ in range(rnd.randint(1, 3)))
        return "call nvim_buf_set_extmark(0, ns, %d, 0, {'virt_lines': [%s], 'virt_lines_above': %s})" % (row, vl, rnd.choice(["v:true", "v:false"]))
    n = len(lines[row].encode())
    # Marks go on char boundaries.
    bounds = [i for i in range(n + 1) if i == n or (lines[row].encode()[i] & 0xC0) != 0x80]
    col = rnd.choice(bounds)
    chunks = []
    for _ in range(rnd.randint(1, 3)):
        c = rnd.choice(CHUNKS)
        chunks.append("[%s]" % ", ".join("'%s'" % x for x in c))
    o = ["'virt_text': [%s]" % ", ".join(chunks), "'virt_text_pos': 'inline'", "'strict': v:false"]
    if rnd.random() < 0.3:
        o.append("'right_gravity': v:false")
    if rnd.random() < 0.3:
        o.append("'hl_mode': '%s'" % rnd.choice(["combine", "replace"]))
    return "call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o))


def cases(seed):
    rnd = random.Random(seed)
    out = []
    for _ in range(300):
        opts = []
        if rnd.random() < 0.3:
            opts.append("set nu")
        if rnd.random() < 0.2:
            opts.append("set nowrap")
        if rnd.random() < 0.25:
            opts.append("set lbr")
        if rnd.random() < 0.2:
            opts.append("set sbr=>>")
        if rnd.random() < 0.15:
            opts.append("set list")
        if rnd.random() < 0.15:
            opts.append("set cul")
        narrow = rnd.random() < 0.5
        hsplit = not narrow and rnd.random() < 0.3
        if narrow:
            opts += ["vsplit", "vertical resize %d" % rnd.choice([12, 20, 30])]
        elif hsplit:
            # A short window above another one: a pointer below its rows (Alt press or drag) scrolls it, `jump_to_mouse`.
            opts += ["split", "resize %d" % rnd.choice([4, 6, 8])]
        long_buf = hsplit or rnd.random() < 0.15
        lines = rnd.sample(LINES, rnd.randint(2, 4))
        if long_buf:
            lines = lines + ["line %d of the long buffer" % i for i in range(30)]
        marks = [mark(rnd, lines) for _ in range(rnd.randint(1, 3))]
        width = 20 if narrow else 80
        r, c = (rnd.randrange(0, 22) if hsplit else rnd.randrange(19, 23) if long_buf else rnd.randrange(0, 8)), rnd.randrange(0, min(width, 40))
        events = [("p", r, c)]
        if rnd.random() < 0.4:
            events.append(("d", rnd.randrange(0, 22) if hsplit else rnd.randrange(19, 23) if long_buf else rnd.randrange(0, 8), rnd.randrange(0, min(width, 40))))
        events.append(("r", events[-1][1], events[-1][2]))
        out.append({"o": opts, "l": lines, "x": marks, "m": events, "alt": len(events) > 2 and rnd.random() < 0.3})
    return out


def job(case):
    a = run(case)
    if a is None:
        return None
    b = run(case)
    return dict(case, r=a) if a == b else None


if __name__ == "__main__":
    seed = int(sys.argv[2]) if len(sys.argv) > 2 else 190
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, cases(seed)) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in r["o"] + r["x"]), "¦".join(V.esc(x) for x in r["l"]), ",".join("%s:%d:%d" % m for m in r["m"]) + (";alt" if r.get("alt") else ""), r["r"]]) + "\n" for r in res))
    print(len(res))
