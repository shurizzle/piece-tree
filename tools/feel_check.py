#!/usr/bin/env python3
"""How rim feels, in a real pty: the time from a flood of input to the frame that shows its end, for each binary given (the first is the
one to compare the others with). Min of `RUNS` runs (default 5).

    cargo build --release -p rim && python3 -I tools/feel_check.py target/release/rim [other/rim ...]

A binary may be given as `label=command with arguments` (`-n` for Neovim: a killed run leaves a swap file that blocks the next one), to compare rim with Neovim on the same cases (both read `big.txt` in the same
pty, the same size and `TERM`):

    python3 -I tools/feel_check.py rim=target/release/rim "nvim=nvim --clean -n"

The typing and paste cases end at the frame that shows their last character (`Q`, `QQQQ`), not at a marker command after an `ESC`: that
needs a pause of 150 ms (a lone `ESC` must not be read as `Alt` with the next key) which would be in every number.

The cases: a key held (`j` x 4000) and text typed (`i` + 3000 chars) in a file of 200 000 lines, a paste of 1 MiB in one write and in
4 KiB writes, and a `:%s` over the file with the window resized meanwhile.
"""
import fcntl
import os
import pty
import re
import select
import shlex
import shutil
import signal
import struct
import sys
import tempfile
import termios
import time

RUNS = int(os.environ.get("RUNS", "5"))
LINES = 200_000

home = tempfile.mkdtemp(dir="/tmp")
big = os.path.join(home, "big.txt")
with open(big, "w") as f:
    for i in range(LINES):
        f.write(f"line {i} of the file with some text to read and to scroll through\n")


class Rim:
    def __init__(self, exe, path):
        self.pid, self.fd = pty.fork()
        if self.pid == 0:
            os.environ["XDG_CONFIG_HOME"] = "/nonexistent"
            os.environ["HOME"] = home
            os.environ["TERM"] = "xterm-256color"
            argv = exe if isinstance(exe, list) else [exe]
            os.execv(argv[0], argv + [path])
        fcntl.ioctl(self.fd, termios.TIOCSWINSZ, struct.pack("HHHH", 40, 120, 0, 0))
        # Never block on a write: rim may be blocked on writing its frames, and then nobody reads them.
        os.set_blocking(self.fd, False)
        self.buf = b""
        # The first frame: rim has asked the terminal for its colors and waits a while for an answer that never comes here.
        self.wait(rb"1,1\s", 20)

    def pump(self, t):
        end = time.time() + t
        while time.time() < end:
            if select.select([self.fd], [], [], 0.002)[0]:
                try:
                    self.buf += os.read(self.fd, 1 << 20)
                except BlockingIOError:
                    pass
                except OSError:
                    return

    def wait(self, pattern, limit):
        """Seconds until `pattern` is in what rim wrote since the last mark (None when it is not in `limit`)."""
        start = time.time()
        rx = re.compile(pattern)
        while time.time() - start < limit:
            if select.select([self.fd], [], [], 0.002)[0]:
                try:
                    self.buf += os.read(self.fd, 1 << 20)
                except BlockingIOError:
                    pass
                except OSError:
                    return None
                if rx.search(self.buf):
                    return time.time() - start
        return None

    def mark(self):
        self.buf = b""

    def send(self, b):
        i = 0
        while i < len(b):
            r, w, _ = select.select([self.fd], [self.fd], [], 0.5)
            if r:
                try:
                    self.buf += os.read(self.fd, 1 << 20)
                except BlockingIOError:
                    pass
                except OSError:
                    return
            if w:
                try:
                    i += os.write(self.fd, b[i : i + 4096])
                except BlockingIOError:
                    pass

    def kill(self):
        os.kill(self.pid, signal.SIGKILL)
        os.waitpid(self.pid, 0)


def timed(exe, setup, run, end_pattern, limit=25):
    """Seconds from the start of `run` (after `setup`) to the frame that matches `end_pattern`; None when it never does."""
    r = Rim(exe, big)
    try:
        setup(r)
        r.pump(0.3)
        r.mark()
        t0 = time.time()
        run(r)
        got = r.wait(end_pattern, limit)
        return None if got is None else time.time() - t0
    finally:
        r.kill()


# The end of each case is a command after its keys: it is run when all of them have been, and its result is what is waited for (the
# frames in between change a few cells each, so the ruler cannot be looked for).
DONE = b':echo "DO"."NE"\r'


def key_flood(r):
    r.send(b"j" * 4000 + b':echo "DO"."NE"\r')


def type_flood(r):
    # The last key is a `Q`, which nothing else on the screen has: the time ends at the frame that draws it, with no pause after it.
    r.send(b"i" + b"x" * 2999 + b"Q")


paste = b"\x1b[200~" + b"".join(f"pasted line {i}\n".encode() for i in range(70_000))[: 1 << 20] + b"QQQQ\x1b[201~"


def leave_insert(r):
    """`ESC` alone (with the next key in the same write it would be `Alt`), then the marker."""
    r.send(b"\x1b")
    r.pump(0.15)
    r.send(DONE)


def enter_insert(r):
    r.send(b"i")


def paste_one(r):
    r.send(paste)


def resize_during(r):
    r.send(b":%s/line/LINE/g\r")
    for h in (30, 20, 40):
        fcntl.ioctl(r.fd, termios.TIOCSWINSZ, struct.pack("HHHH", h, 100, 0, 0))
        os.kill(r.pid, signal.SIGWINCH)
        r.pump(0.05)
    r.send(b':echo "DO"."NE"\r')


def scroll_flood(r):
    r.send(b"\x05" * 2000 + DONE)


def search_end(r):
    r.send(b"/line 199999\r" + DONE)


def jump_around(r):
    r.send(b"Ggg" * 50 + DONE)


CASES = [
    ("hold j x4000", None, key_flood, rb"DONE"),
    ("scroll ^E x2000", None, scroll_flood, rb"DONE"),
    ("/line 199999", None, search_end, rb"DONE"),
    ("G gg x50", None, jump_around, rb"DONE"),
    ("type 3000 chars", None, type_flood, rb"Q"),
    ("paste 1 MiB", enter_insert, paste_one, rb"QQQQ"),
    ("%s + resize", None, resize_during, rb"DONE"),
]


def parse(arg):
    """`(label, argv)` of an argument: a path, or `label=command with arguments` (the command is looked up in `PATH`)."""
    if "=" in arg and not os.path.exists(arg):
        label, cmd = arg.split("=", 1)
        argv = shlex.split(cmd)
        argv[0] = shutil.which(argv[0]) or os.path.abspath(argv[0])
        return label, argv
    exe = os.path.abspath(arg)
    return os.path.basename(os.path.dirname(os.path.dirname(exe))), [exe]


def main(args):
    exes = [parse(a) for a in args]
    print(f"{'case':<20}" + "".join(f"{label:>18}" for label, _ in exes))
    for name, setup, run, pat in CASES:
        row = []
        for _, exe in exes:
            ts = [timed(exe, setup or (lambda r: None), run, pat) for _ in range(RUNS)]
            ts = [t for t in ts if t is not None]
            row.append(f"{min(ts) * 1000:.0f} ms" if ts else "never")
        print(f"{name:<20}" + "".join(f"{c:>18}" for c in row), flush=True)


if __name__ == "__main__":
    main(sys.argv[1:] or ["target/release/rim"])
