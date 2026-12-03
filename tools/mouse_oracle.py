#!/usr/bin/env python3
"""Records what Neovim does with clicks and drags, as `crates/rim/src/editor/mouse.cases`.

Usage: python3 -I tools/mouse_oracle.py crates/rim/src/editor/mouse.cases
Each case is run in a fresh `nvim` in a pty (24x80, `TERM=xterm-256color`) that gets SGR mouse reports (press, drag, release; the terminal
tells the clicks apart by time, so they are sent at once); then `mode()`, `getpos('v')` and `getpos('.')` are read through a `<Cmd>` mapping
on F5. The test `clicks_and_drags_select_as_neovim_does` replays the same events. Needs `nvim` 0.12.6.
"""
import os, pty, sys, time, select, json, random, tempfile
TEXT = ["foo(bar, baz) + qux[1]", "  if (a && b) {", "  x = y->z + 12;", "end", "日本語 text ünï ok", ""]


def run(sel, model, events):
    out = tempfile.mktemp().replace("%", "")
    pid, fd = pty.fork()
    if pid == 0:
        os.environ["TERM"] = "xterm-256color"
        os.execvp("nvim", ["nvim", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", "-c", "set mouse=a nonumber norelativenumber laststatus=0 selection=%s mousemodel=%s" % (sel, model), "-c", "call setline(1, %s)" % json.dumps(TEXT), "-c", "let @\"='xyz'", "-c", "noremap <F5> <Cmd>call writefile([mode(), string(getpos('v')[1:2]), string(getpos('.')[1:2]), join(getline(1, '$'), '<Bar>'), @/], '%s')<CR>" % out])
    import fcntl, signal, struct, termios
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

    def drain(t=0.25):
        end = time.time() + t
        while time.time() < end:
            r, _, _ = select.select([fd], [], [], 0.05)
            if r:
                try:
                    os.read(fd, 65536)
                except OSError:
                    return

    def send(s):
        os.write(fd, s.encode())
        drain(0.08)

    drain(1.0)
    for ev in events:
        kind = ev[0]
        if kind == "k":
            send(ev[1])
            continue
        _, button, mods, r, c = ev
        code = {"l": 0, "m": 1, "r": 2}[button] + mods
        if kind == "p":
            send("\x1b[<%d;%d;%dM" % (code, c + 1, r + 1))
        elif kind == "r":
            send("\x1b[<%d;%d;%dm" % (code, c + 1, r + 1))
        else:
            send("\x1b[<%d;%d;%dM" % (code + 32, c + 1, r + 1))
    send("\x1b[15~")
    drain(0.3)
    res = open(out).read().split("\n")[:5] if os.path.exists(out) else None
    try:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
    except Exception:
        pass
    os.close(fd)
    if os.path.exists(out):
        os.remove(out)
    return res


from concurrent.futures import ThreadPoolExecutor

random.seed(4)
P = [(r, c) for r in range(len(TEXT)) for c in [0, 1, 2, 3, 4, 5, 8, 9, 13, 14, 15, 18, 22, 23, 30]]


def click(p, button="l", mods=0):
    return [("p", button, mods, p[0], p[1]), ("r", button, mods, p[0], p[1])]


def drag(a, b, button="l", mods=0):
    return [("p", button, mods, a[0], a[1]), ("d", button, mods, b[0], b[1]), ("r", button, mods, b[0], b[1])]


scen = []
for _ in range(120):
    kind = random.choice(["single", "double", "triple", "quad", "drag", "dbl_drag", "tri_drag", "two"])
    a, b = random.choice(P), random.choice(P)
    ev = {"single": lambda: click(a), "double": lambda: click(a) * 2, "triple": lambda: click(a) * 3, "quad": lambda: click(a) * 4, "drag": lambda: drag(a, b), "dbl_drag": lambda: click(a) + drag(a, b), "tri_drag": lambda: click(a) * 2 + drag(a, b), "two": lambda: click(a) + click(b)}[kind]()
    scen.append(("popup_setpos", ev))
# The right button, the middle button and the modifiers, under both models; some start with a Visual area typed.
for _ in range(240):
    model = random.choice(["extend", "popup_setpos", "popup"])
    a, b = random.choice(P), random.choice(P)
    pre = random.choice([[], [], [("k", "v")], [("k", "vjl")], [("k", "V")], [("k", "\x16jl")], [("k", "lvlj")]])
    kind = random.choice(["right", "right_drag", "shift", "alt", "middle", "shift_right", "click_right", "dbl_right"])
    ev = {
        "right": lambda: click(a, "r"),
        "right_drag": lambda: drag(a, b, "r"),
        "shift": lambda: click(a, "l", 4),
        "alt": lambda: click(a, "l", 8),
        "middle": lambda: click(a, "m"),
        "shift_right": lambda: click(a, "r", 4),
        "click_right": lambda: click(a) + click(b, "r"),
        "dbl_right": lambda: click(a) * 2 + click(b, "r"),
    }[kind]()
    scen.append((model, pre + ev))
jobs = [(sel, model, ev) for sel in ["inclusive", "exclusive", "old"] for model, ev in scen]


def job(j):
    sel, model, ev = j
    for _ in range(3):
        r = run(sel, model, ev)
        if r:
            return (sel, model, ev, r)
    return (sel, model, ev, None)


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = list(ex.map(job, jobs))
    lines = []
    for sel, model, ev, r in res:
        if not r:
            continue
        evs = ",".join(("k:" + e[1]) if e[0] == "k" else "%s%s:%d:%d:%d" % (e[0], e[1], e[3], e[4], e[2]) for e in ev)
        lines.append("\t".join([sel, model, evs, r[0], r[1].strip("[]").replace(" ", ""), r[2].strip("[]").replace(" ", ""), r[3], r[4]]))
    open(sys.argv[1], "w").write("\n".join(lines) + "\n")
    print(len(lines))
