#!/usr/bin/env python3
"""Records what Neovim does with clicks and drags, as `crates/rim/src/editor/mouse.cases`.

Usage: python3 -I tools/mouse_oracle.py crates/rim/src/editor/mouse.cases
       python3 -I tools/mouse_oracle.py crates/rim/src/editor/mousemap.cases map
Each case is run in a fresh `nvim` in a pty (24x80, `TERM=xterm-256color`) that gets SGR mouse reports (press, drag, release; the terminal
tells the clicks apart by time, so they are sent at once); then `mode()`, `getpos('v')` and `getpos('.')` are read through a `<Cmd>` mapping
on F5. The test `clicks_and_drags_select_as_neovim_does` replays the same events. Needs `nvim` 0.13.0.
With `map` the cases are mappings of mouse keys (`<LeftMouse>`, `<2-LeftMouse>`..., `<S-2-LeftMouse>`, a key mapped to another, `<Nop>` on
the wheel) and the click counts of `check_multiclick` (`os/input.c`: the same key at the same cell within 'mousetime', at most four, a
drag on the cell of the event before dropped); the mappings log into `@/`. `mouse_mappings_do_what_neovim_does` replays them.
Events are 0.2 s apart (the drain after each); `w:N` waits N ms more.
"""
import os, re, pty, sys, time, select, json, random, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
TEXT = ["foo(bar, baz) + qux[1]", "  if (a && b) {", "  x = y->z + 12;", "end", "日本語 text ünï ok", ""]
# A clipboard provider that keeps what is copied, so that `"+` works in a pty without one.
CLIPBOARD = "let g:clipboard = {'name': 'oracle', 'copy': {'+': {l, t -> extend(g:, {'_cb': [l, t]})}, '*': {l, t -> extend(g:, {'_cb': [l, t]})}}, 'paste': {'+': {-> get(g:, '_cb', [[''], 'v'])}, '*': {-> get(g:, '_cb', [[''], 'v'])}}}"
# F5 writes the state to a file; it works in Insert mode and on the command line too.
DUMP = "%s <F5> <Cmd>call writefile([mode(), string(getpos('v')[1:2]), string(getpos('.')[1:2]), join(getline(1, '$'), '<Bar>'), @/], '%s')<CR>"


def run(sel, model, events, rl=False):
    out = tempfile.mktemp().replace("%", "")
    pid, fd = pty.fork()
    if pid == 0:
        os.environ["TERM"] = "xterm-256color"
        os.execvp(oracle_nvim.NVIM, ["nvim", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", "-c", "set mouse=a nonumber norelativenumber laststatus=0 selection=%s mousemodel=%s%s" % (sel, model, " rightleft" if rl else ""), "-c", "call setline(1, %s)" % json.dumps(TEXT), "-c", "let @\"='xyz'", "-c", CLIPBOARD, "-c", DUMP % ("noremap", out), "-c", DUMP % ("noremap!", out)])
    import fcntl, signal, struct, termios
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))

    def drain(t=0.25):
        end, got = time.time() + t, b""
        while time.time() < end:
            r, _, _ = select.select([fd], [], [], 0.05)
            if r:
                try:
                    got += os.read(fd, 65536)
                except OSError:
                    break
        return got

    # Whether a pop-up menu is open: its rows are drawn when it opens and again when the selection changes, and the area is painted over
    # without them when it closes; a redraw that changes nothing writes nothing.
    state = {"open": False}
    rows = re.compile(rb"Inspect|Paste|Select\s*All|How-to|Copy|Cut|Delete")

    def send(s):
        os.write(fd, s.encode())
        out = re.sub(rb"\x1b\[[0-9;?]*[a-zA-Z]|\x1b\(B", b"", drain(0.2))
        if rows.search(out):
            state["open"] = True
        elif out and state["open"]:
            state["open"] = False

    drain(1.0)
    for ev in events:
        kind = ev[0]
        if kind == "w":
            time.sleep(ev[1] / 1000)
            continue
        if kind == "k" and ev[1].startswith(":"):
            # A command line goes at once (no Esc in it to be mistaken).
            send(ev[1])
            continue
        if kind == "k":
            # One key at a time: Esc written with the key before it is taken for the start of another sequence.
            for ch in ev[1]:
                send(ch)
            continue
        _, button, mods, r, c = ev
        code = {"l": 0, "m": 1, "r": 2, "x": 0, "u": 64, "w": 65}[button] + mods
        if kind == "n":
            # The pointer moves with no button pressed.
            send("\x1b[<35;%d;%dM" % (c + 1, r + 1))
        elif kind == "p":
            send("\x1b[<%d;%d;%dM" % (code, c + 1, r + 1))
        elif kind == "r":
            send("\x1b[<%d;%d;%dm" % (code, c + 1, r + 1))
        else:
            send("\x1b[<%d;%d;%dM" % (code + 32, c + 1, r + 1))
    # A pop-up menu that is still open (its text was drawn by the last event) takes keys of its own, and a mapping run inside it
    # sees another state: Esc closes it first.
    if state["open"]:
        send("\x1b")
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
# The pop-up menu: a right click, the pointer moving over its rows, then a click, a release, a key or Esc.
for _ in range(380):
    model = random.choice(["popup", "popup_setpos"])
    a = random.choice([p for p in P if p[0] < 5])
    pre = random.choice([[], [], [("k", "v")], [("k", "vjl")], [("k", "V")], [("k", "\x16jl")], [("k", "lvlj")], [("k", "i")], [("k", "Ahello")]])
    k = random.choice([1, 2, 3, 4, 4, 6])
    row, col = a[0] + 1 + k, a[1] + random.choice([0, 1, 2])
    ev = click(a, "r")
    # (The pointer moving with no button is left out: when Neovim takes it depends on the timing of the pty.)
    end = random.choice(["lclick", "rrelease", "keys", "esc", "outside", "drag", "drag"])
    if end == "lclick":
        ev += [("p", "l", 0, row, col), ("r", "l", 0, row, col)]
    elif end == "rrelease":
        ev += [("d", "r", 0, row, col), ("r", "r", 0, row, col)]
    elif end == "keys":
        ev.append(("k", "j" * random.randint(1, 5) + random.choice(["\r", "\x1b", "k\r", "\x03"])))
    elif end == "outside":
        ev += [("p", "l", 0, 20, 60)]
    elif end == "drag":
        ev += [("d", "l", 0, row, col), ("r", "l", 0, row, col)]
    scen.append((model, pre + ev))
jobs = [(sel, model, ev, False) for sel in ["inclusive", "exclusive", "old"] for model, ev in scen if sel == "inclusive" or not any(e[0] == "n" or e[1] == "x" for e in ev)]


def mirrored(ev):
    """The same events in a 'rightleft' window: a column is counted from the right edge of the screen."""
    return [e if e[0] == "k" else (e[0], e[1], e[2], e[3], 79 - e[4]) for e in ev]


# The same kinds of events with 'rightleft': a click and a drag at the mirrored places, the other buttons and the pop-up menu.
random.seed(5)
for sel in ["inclusive", "inclusive", "exclusive"]:
    for model, ev in random.sample(scen, 260):
        if not any(e[0] == "n" or e[1] == "x" for e in ev):
            jobs.append((sel, model, mirrored(ev), True))


def job(j):
    sel, model, ev, rl = j
    # A pop-up menu makes the result depend on the timing of the pty at times: it is kept when two runs agree.
    need = 2 if model != "extend" and any(e[0] != "k" and e[1] == "r" for e in ev) else 1
    got = []
    for _ in range(6):
        r = run(sel, model, ev, rl)
        if r:
            got.append(r)
            if len(got) >= need and all(g == got[0] for g in got):
                return (sel, model, ev, rl, r)
            if len(got) > need:
                break
    return (sel, model, ev, rl, None)


def cmd(s):
    return ("k", ":" + s + "\r")


def log(tok):
    return "<Cmd>let @/ .= '%s'<CR>" % tok


# Every left button key with 1 to 4 clicks logs itself and goes on in Normal, Visual and Operator-pending mode (`noremap`: the key of the right side is not mapped again).
LOGALL = [cmd("noremap <%s%s> %s<%s%s>" % (n, k, log(k[4] + (n[:1] or "1")), n, k)) for k in ["LeftMouse", "LeftDrag", "LeftRelease"] for n in ["", "2-", "3-", "4-"]]
LOGALL += [cmd("noremap <S-%s> %s<S-%s>" % (k, log("S" + k[:1]), k)) for k in ["LeftMouse", "2-LeftMouse"]]
if len(sys.argv) > 2 and sys.argv[2] == "map":
    A, B = (1, 5), (2, 9)
    tall = [("k", "40o\x1bgg")]
    wheel = [("p", "w", 0, B[0], B[1])]
    same_drag = [("p", "l", 0, A[0], A[1]), ("d", "l", 0, A[0], A[1]), ("d", "l", 0, B[0], B[1]), ("r", "l", 0, B[0], B[1])]
    cases = [
        [cmd("nnoremap <LeftMouse> " + log("L"))] + click(A),
        [cmd("nnoremap <LeftMouse> x")] + click(A),
        [cmd("nnoremap <LeftMouse> " + log("L") + "<LeftMouse>")] + click(A),
        [cmd("nnoremap <RightMouse> <LeftMouse>")] + click(A, "r"),
        [cmd("nnoremap <RightMouse> <LeftMouse>")] + click(B) + click(A, "r"),
        [cmd("nnoremap <RightMouse> " + log("r1")), cmd("nnoremap <2-RightMouse> " + log("r2"))] + click(A, "r") * 2,
        [cmd("nnoremap <2-LeftMouse> " + log("2"))] + click(A) * 2,
        [cmd("nnoremap <3-LeftMouse> " + log("3"))] + click(A) * 3,
        [cmd("nnoremap <4-LeftMouse> " + log("4"))] + click(A) * 4,
        tall + [cmd("nnoremap <ScrollWheelDown> <Nop>")] + wheel * 2,
        tall + wheel * 2,
        tall + [cmd("nnoremap <ScrollWheelDown> " + log("W"))] + wheel,
        LOGALL + click(A),
        LOGALL + click(A) * 2,
        LOGALL + click(A) * 3,
        LOGALL + click(A) * 4,
        LOGALL + click(A) * 5,
        LOGALL + click(A) + click(B) + click(A),
        LOGALL + click(A) + click(A, "l", 4),
        LOGALL + click(A, "l", 4) * 2,
        LOGALL + click(A) + drag(A, B),
        LOGALL + click(A) * 2 + drag(A, B),
        LOGALL + same_drag,
        LOGALL + [cmd("set mousetime=2000")] + click(A) + [("k", "l")] + click(A),
        LOGALL + [cmd("set mousetime=1000")] + click(A) + [("w", 500)] + click(A),
        LOGALL + [cmd("set mousetime=100")] + click(A) * 2,
        LOGALL + click(A) + [("w", 600)] + click(A),
        LOGALL + click(A, "r") + click(A),
    ]
    jobs = [("inclusive", model, ev, False) for model in ["popup_setpos", "extend"] for ev in cases]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = list(ex.map(job, jobs))
    lines = []
    for sel, model, ev, rl, r in res:
        if not r:
            continue
        # Not compared: a menu item that opens the help (`How-to disable mouse`), and what an Insert mode pop-up does with an item
        # (the clipboard provider of the pty answers an empty paste differently) or with CTRL-C.
        insert = any(e[0] == "k" and (e[1].startswith("i") or e[1].startswith("Ahello")) for e in ev[:1])
        executes = any(e[0] == "k" and ("\r" in e[1] or "\x03" in e[1]) or e[1] in ("l", "r") and e[0] in ("p", "d") and e[3] > 0 for e in ev[1:])
        if "vim_diff" in r[3] or (insert and model != "extend" and executes):
            continue
        evs = ",".join(("k:" + e[1]) if e[0] == "k" else ("w:%d" % e[1]) if e[0] == "w" else "%s%s:%d:%d:%d" % (e[0], e[1], e[3], e[4], e[2]) for e in ev)
        lines.append("\t".join([sel, model, evs, r[0], r[1].strip("[]").replace(" ", ""), r[2].strip("[]").replace(" ", ""), r[3], r[4]] + (["rl"] if rl else [])))
    open(sys.argv[1], "w").write("\n".join(lines) + "\n")
    print(len(lines))
