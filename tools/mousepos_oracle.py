#!/usr/bin/env python3
"""Records what Neovim's `getmousepos()`, `screenrow()`, `screencol()`, `screenpos()` and the window sizes give after a click or a
drag of the left button, as
`crates/rim/src/editor/mousepos.cases`.

Usage: python3 -I tools/mousepos_oracle.py crates/rim/src/editor/mousepos.cases
Each case is a fresh `nvim` in a pty (24x80, `TERM=xterm-256color`) with the text of `TEXT`, the commands of its setup and one click
(press and release of the left button; none for `-1:-1`) or one drag (`row:col>row:col`: press, drag to the second cell,
release, as the drags of `DRAGS` move status rows and separators); F5 then writes the values through a `<Cmd>` mapping. A line of
the file is the setup (the commands joined by `|`), the cell of the click (`row:col`, from 0) and the JSON of the values. The test
`getmousepos_and_the_screen_positions_are_those_of_neovim` replays them. Needs `nvim` 0.13.0.
"""
import os, pty, sys, time, select, json, tempfile, signal, fcntl, struct, termios
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim

TEXT = ["short", "a\tb\tc", "日本語 wide", "x" * 100, "fold1", "fold2", "fold3", "end"]
SETUPS = [
    "set nonu laststatus=2",
    "set nu laststatus=2",
    "set nonu laststatus=2|5,7fold",
    "set nonu laststatus=2|vsplit|split",
    "set nonu nowrap laststatus=2|normal! 4G90|",
    "set nu signcolumn=yes foldcolumn=2 laststatus=2",
    "set nonu laststatus=0",
    "set rl nonu laststatus=2",
    "set rl nu laststatus=2|vsplit",
    # floats: text, window bar, status line and border; one that cannot be focused lets the click through
    "set nonu laststatus=2|let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 20})|call win_execute(w, 'setlocal winbar=BAR statusline=%l:%c')",
    "set nonu laststatus=2|let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 20, 'border': 'single'})|call win_execute(w, 'setlocal winbar=BAR statusline=%l:%c')",
    "set nonu laststatus=2|let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 20, 'focusable': v:false})",
]
CELLS = [(0, 0), (0, 3), (0, 10), (1, 1), (1, 2), (1, 5), (1, 9), (2, 1), (2, 2), (2, 3), (2, 7), (3, 50), (4, 10), (4, 25), (5, 1),
         (6, 0), (8, 3), (12, 0), (21, 5), (22, 5), (22, 79), (23, 5), (5, 40), (5, 39), (11, 30), (11, 41), (10, 5), (-1, -1)]
# Drags of a status row or a separator: the setup and the two cells.
DRAGS = [(s, a, b) for s in ["set nonu laststatus=2|split|vsplit", "set nonu laststatus=2|vsplit|split"]
         for a, b in [((11, 5), (5, 5)), ((11, 5), (18, 5)), ((11, 5), (0, 5)), ((11, 5), (23, 5)), ((22, 5), (20, 5)), ((22, 5), (23, 5)),
                      ((22, 5), (2, 5)), ((5, 40), (5, 10)), ((5, 40), (5, 70)), ((5, 40), (5, 0)), ((5, 40), (5, 79)), ((15, 40), (15, 20))]]
DRAGS += [("set nonu laststatus=2 ch=3|split", (10, 5), (22, 5)), ("set nonu laststatus=2 ch=3|split", (20, 5), (23, 5)), ("set nonu laststatus=2|split|split", (7, 5), (20, 5)),
          ("set nonu laststatus=2 wmh=0|split|split", (7, 5), (0, 5)), ("set nonu laststatus=2 wfh|split", (11, 5), (15, 5))]
# The positions `screenpos()` is asked for, in the current window.
SPOS = [(1, 1), (2, 3), (3, 4), (4, 85), (5, 1), (6, 2), (8, 1), (9, 1)]
DUMP = ("noremap <F5> <Cmd>call writefile([json_encode([getmousepos(), screenrow(), screencol(), "
        "map(%s, {_, p -> screenpos(win_getid(), p[0], p[1])}), winrestcmd(), &ch])], '%s')<CR>")


def run(setup, cell):
    out = tempfile.mktemp().replace("%", "")
    pid, fd = pty.fork()
    if pid == 0:
        os.environ["TERM"] = "xterm-256color"
        os.execvp(oracle_nvim.NVIM, ["nvim", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", "-c", "set mouse=a", "-c", "call setline(1, %s)" % json.dumps(TEXT),
                           "-c", setup, "-c", DUMP % (json.dumps(SPOS), out)])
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

    drain(1.0)
    if len(cell) == 2 and isinstance(cell[0], tuple):
        (r, c), (r2, c2) = cell
        clicks = ["\x1b[<0;%d;%dM" % (c + 1, r + 1), "\x1b[<32;%d;%dM" % (c2 + 1, r2 + 1), "\x1b[<0;%d;%dm" % (c2 + 1, r2 + 1)]
    else:
        r, c = cell
        # (-1, -1) is no click: what the values are before any mouse event.
        clicks = ["\x1b[<0;%d;%dM" % (c + 1, r + 1), "\x1b[<0;%d;%dm" % (c + 1, r + 1)] if r >= 0 else []
    for s in clicks + ["\x1b[15~"]:
        os.write(fd, s.encode())
        drain(0.25)
    res = open(out).read().strip() if os.path.exists(out) else None
    try:
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
    except Exception:
        pass
    os.close(fd)
    if os.path.exists(out):
        os.remove(out)
    return res


def main():
    from concurrent.futures import ThreadPoolExecutor
    jobs = [(s, c) for s in SETUPS for c in CELLS] + [(s, (a, b)) for s, a, b in DRAGS]
    with ThreadPoolExecutor(8) as pool:
        res = list(pool.map(lambda j: run(*j), jobs))
    with open(sys.argv[1], "w") as f:
        for (s, c), r in zip(jobs, res):
            if r is None:
                sys.exit("no answer for %s %s" % (s, c))
            # Sorted keys, as rim writes a Dictionary; the blanks are those of `json_encode()`.
            v = json.loads(r)
            cell = "%d:%d>%d:%d" % (*c[0], *c[1]) if isinstance(c[0], tuple) else "%d:%d" % c
            f.write("%s\t%s\t%s\n" % (s, cell, json.dumps(v, sort_keys=True, ensure_ascii=False)))
    print("%d cases" % len(jobs))


if __name__ == "__main__":
    main()
