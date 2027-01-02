#!/usr/bin/env python3
"""Checks how `rim` reads the terminal, in a real pty: keys typed before it is ready, a lone `ESC` and `'ttimeoutlen'`, `ESC` + key as `Alt`, a bracketed paste split
over reads, a resize with no key, `rim -` (the text on stdin, the keys on the tty), and the timeout of a mapping that is only started.
Run it twice, to try both ways the loop has of reading the tty: the descriptor (the default) and the thread (`RIM_INPUT_THREAD=1`).

    cargo build -p rim && python3 -I tools/input_check.py target/debug/rim
    RIM_INPUT_THREAD=1 python3 -I tools/input_check.py target/debug/rim
"""
import fcntl
import os
import pty
import select
import shutil
import struct
import sys
import tempfile
import termios
import time


def answer_dsr(fd, tail, data):
    """Answers each status report request `CSI 5n` in `data` with `CSI 0n` as a terminal does (`tail`: the last bytes read before, a
    request may come in two reads); returns the tail for the next read."""
    buf = tail + data
    for _ in range(buf.count(b"\x1b[5n")):
        os.write(fd, b"\x1b[0n")
    return buf[-3:]

exe = sys.argv[1]
home = tempfile.mkdtemp(dir="/tmp")
failures = []


class Rim:
    """`rim` on a pty; `cmd` is run by `sh` when given (`rim -` needs a pipe)."""

    def __init__(self, args=(), shell=None, early=b""):
        self.pid, self.fd = pty.fork()
        if self.pid == 0:
            os.environ["XDG_CONFIG_HOME"] = "/nonexistent"
            os.environ["HOME"] = home
            os.environ["TERM"] = "xterm-256color"
            if shell:
                os.execv("/bin/sh", ["sh", "-c", shell.replace("RIM", exe)])
            os.execv(exe, [exe, *args])
        fcntl.ioctl(self.fd, termios.TIOCSWINSZ, struct.pack("HHHH", 20, 60, 0, 0))
        self.seen = b""
        self.dsr_tail = b""
        # Keys typed before rim is ready: it must keep them (Neovim does).
        if early:
            self.send(early)
        # rim asks the terminal for its colors and modes: none come here, the status report answered (`answer_dsr`) ends the wait; the first run of a fresh build on
        # macOS takes seconds before it writes anything, so the wait is long, and a start that never comes fails every check at once.
        end = time.time() + 60
        while b"\x1b[?1002h" not in self.seen:
            if time.time() > end:
                sys.exit(f"rim did not start in 60 s (no mouse reporting written): {self.seen[-300:]!r}")
            self.pump(0.1)

    def pump(self, t):
        out, end = b"", time.time() + t
        while time.time() < end:
            if select.select([self.fd], [], [], 0.05)[0]:
                try:
                    data = os.read(self.fd, 65536)
                except OSError:
                    break
                self.dsr_tail = answer_dsr(self.fd, self.dsr_tail, data)
                out += data
        self.seen += out
        return out

    def send(self, b):
        os.write(self.fd, b)

    def ask(self, expr, wait=0.5):
        """The value of a Vimscript expression, through `:echo`."""
        # The typed line is not drawn while its keys come in a row, and `draw` writes only the cells that changed: with the last answer on
        # the row only the digits that differ would come, so the row is emptied first.
        self.send(b':echo ""\r')
        self.pump(0.1)
        self.send(b':echo "<<".(' + expr.encode() + b').">>"\r')
        out = self.pump(wait)
        s = out.decode("utf8", "replace")
        i = s.rfind("<<")
        j = s.find(">>", i)
        return s[i + 2 : j] if i >= 0 and j >= 0 else None

    def quit(self):
        self.send(b":qa!\r")
        self.pump(0.3)
        try:
            os.waitpid(self.pid, 0)
        except ChildProcessError:
            pass


def check(name, ok):
    print(("ok   " if ok else "FAIL ") + name)
    if not ok:
        failures.append(name)


# Keys typed right after the start, before rim reads the tty and while it waits for the answers to its queries, are all kept, in order.
r = Rim(early=b"ixy\x1b")
r.pump(0.3)
check("keys typed before rim is ready are kept", [r.ask("getline(1)"), r.ask("mode()")] == ["xy", "n"])
r.quit()

# A lone ESC is the key `Esc` once 'ttimeoutlen' (50 ms) has passed, and not before the next key arrives.
r = Rim()
r.send(b"ix")
r.pump(0.2)
r.send(b"\x1b")
r.pump(0.4)
check("a lone ESC leaves Insert mode", r.ask("mode()") == "n")
# `ESC j` written together is `Alt-j`, and ESC with a key long after it is two keys.
r.send(b":nnoremap <M-j> :let g:alt = 1<CR>\r:let g:alt = 0\r")
r.pump(0.3)
r.send(b"\x1bj")
r.pump(0.3)
check("ESC and j in one write is Alt-j", r.ask("g:alt") == "1")
r.send(b":let g:alt = 0\r")
r.pump(0.2)
r.send(b"\x1b")
r.pump(0.3)
r.send(b"j")
r.pump(0.3)
check("ESC then j after the timeout is two keys", r.ask("g:alt") == "0")
# With a long 'ttimeoutlen' the same two keys, written apart, are one.
r.send(b":set ttimeoutlen=600\r")
r.pump(0.3)
r.send(b"\x1b")
r.pump(0.2)
r.send(b"j")
r.pump(0.3)
check("ESC then j inside 'ttimeoutlen' is Alt-j", r.ask("g:alt") == "1")
# A negative one uses 'timeoutlen'; with 'nottimeout' and 'nottimeout' ESC waits for ever (the next key is `Alt`).
r.send(b":set ttimeoutlen=-1 timeoutlen=200 | let g:alt = 0\ri")
r.pump(0.3)
r.send(b"\x1b")
r.pump(0.6)
check("a negative 'ttimeoutlen' falls back to 'timeoutlen'", r.ask("mode()") == "n")
r.send(b":set nottimeout notimeout | let g:alt = 0\r")
r.pump(0.3)
r.send(b"\x1b")
r.pump(0.6)
r.send(b"j")
r.pump(0.3)
check("with both off a lone ESC waits for more", r.ask("g:alt") == "1")
r.quit()

# A paste in two reads, the second half after the first has been parsed.
r = Rim()
r.send(b"i\x1b[200~hel")
r.pump(0.3)
r.send(b"lo\x1b[201~\x1b")
r.pump(0.4)
check("a paste split over two reads is one paste", r.ask("getline(1)") == "hello")
r.quit()

# A long paste in pieces with pauses (and the marker cut in two) lands whole, in one undo step, and the text shows before the end.
r = Rim()
r.send(b"i")
r.pump(0.3)
r.send(b"\x1b[200~" + b"a" * 1000 + b"\n")
out = r.pump(0.4)
check("the first piece of a paste is drawn before the end comes", b"aaaaaaaaaa" in out)
# The pty holds a few KB: write in small pieces and read what rim draws between them, or both ends wait for each other.
for _ in range(3):
    for _ in range(5):
        r.send(b"b" * 1000)
        r.pump(0.05)
    r.send(b"\n")
    r.pump(0.1)
# The end marker cut in two, the halves written one after the other (what waits for longer than 'ttimeoutlen' is text, as in Neovim).
r.send(b"c\x1b[20")
r.send(b"1~\x1b")
r.pump(1.0)
# The echoed command must fit the 60 columns, or its wrap is read as the answer.
check("a paste in pieces is all there", [r.ask("line('$')"), r.ask("len(getline(1))"), r.ask("len(getline(2))")] == ["5", "1000", "5000"])
check("and the marker is not text", r.ask("getline(5)") == "c")
r.send(b"u")
r.pump(0.3)
check("and it is one undo step", [r.ask("line('$')"), r.ask("len(getline(1))")] == ["1", "0"])
r.quit()

# A resize repaints without a key.
r = Rim()
r.pump(0.3)
fcntl.ioctl(r.fd, termios.TIOCSWINSZ, struct.pack("HHHH", 12, 40, 0, 0))
check("a resize repaints with no key", len(r.pump(0.8)) > 0)
r.quit()

# A mapping that is only started waits 'timeoutlen', then goes as it is.
r = Rim()
r.send(b":set timeoutlen=300\r:inoremap jk <Esc>\r")
r.pump(0.3)
r.send(b"ijk")
r.pump(0.2)
check("a mapping that is completed runs at once", r.ask("mode()") == "n")
r.send(b"ij")
r.pump(0.7)
r.send(b"\x1b")
r.pump(0.3)
check("a mapping that is only started gives up after 'timeoutlen'", r.ask("getline(1)") == "j")
r.quit()


# `getchar()` waits for a key of the terminal, draws what the script has echoed first, and a lone ESC it gets is `<Esc>`.
r = Rim()
r.send(b':nnoremap Z :let g:c = getchar()<CR>\r:nnoremap Y :echo "PROMPT"<Bar>let g:c = getchar()<CR>\r')
r.pump(0.3)
r.send(b"Z")
r.pump(0.3)
r.send(b"j")
r.pump(0.3)
check("getchar() gets the next key from the terminal", r.ask("g:c") == "106")
r.send(b"Z")
r.pump(0.2)
r.send(b"\x1b")
r.pump(0.4)
check("getchar() gets a lone ESC as 27", r.ask("g:c") == "27")
r.send(b"Y")
check("the screen shows the message while getchar() waits", b"PROMPT" in r.pump(0.5))
r.send(b"k")
r.pump(0.3)
check("and the key ends the wait", r.ask("g:c") == "107")
check("getchar(0) with nothing typed is 0 at once", r.ask("getchar(0)") == "0")
r.quit()

# The mapping of the user's init: a macro on each line of a Visual selection, the register read with getchar().
r = Rim()
r.send(b':call setline(1, ["a", "b", "c"])\r:let @q = "A!\\<Esc>"\r')
r.pump(0.3)
r.send(b':xnoremap @ :<C-u>exe ":\'<,\'>normal @".nr2char(getchar())<CR>\r')
r.pump(0.3)
r.send(b"ggVj@")
r.pump(0.3)
r.send(b"q")
r.pump(0.4)
check("a Visual @ with getchar() runs the macro on each line", r.ask("join(getline(1, 3), ',')") == "a!,b!,c")
r.quit()

# A write that ends wakes the loop: its outcome shows with no key and no polling.
r = Rim()
out = os.path.join(home, "written.txt")
r.send(b':call setline(1, map(range(20000), "v:val . \' text\'"))\r')
r.pump(0.3)
r.send(b":w! " + out.encode() + b"\r")
shown = r.pump(1.5)
check("the outcome of a :w shows with no key", b"written" in shown)
check("and the file is there", os.path.exists(out) and os.path.getsize(out) > 100000)
r.quit()

# The terminal is raw while rim runs, and what it was before when rim is gone (a shell after it asks `stty` for the flags).
r = Rim(shell="RIM; echo STTY; stty -a")
lflag = termios.tcgetattr(r.fd)[3]
check("rim puts the terminal in raw mode", not lflag & (termios.ICANON | termios.ECHO | termios.ISIG))
r.send(b"\x1b")
r.pump(0.3)
r.send(b":qa!\r")
tail = r.pump(1.5).decode("utf8", "replace")
flags = tail.split("STTY", 1)[-1]
words = flags.replace(";", " ").split()
check("and gives it back when it quits", all(f in words for f in ("icanon", "echo", "isig")))

# `:sleep` runs the loop: the screen shows what was echoed, CTRL-C ends it (and is taken), the other keys wait for its end.
r = Rim()
r.send(b':echo "HELLO" | sleep 2\r')
check("the screen shows the message while :sleep waits", b"HELLO" in r.pump(0.6))
r.pump(2.0)
t0 = time.time()
r.send(b":sleep 5\r")
r.pump(0.3)
r.send(b"\x03")
r.send(b':echo "SLEPT"\r')
check("CTRL-C ends :sleep", b"SLEPT" in r.pump(1.5) and time.time() - t0 < 3)
r.send(b":call setline(1, 'abc')\r:sleep 1500m\r")
r.pump(0.3)
r.send(b"x")
r.pump(0.3)
check("a key typed during :sleep is not taken before its end", r.ask("getline(1)", wait=0.2) in (None, "abc"))
r.pump(1.5)
check("and it is taken after", r.ask("getline(1)") == "bc")
r.quit()

# `rim -`: the text is on stdin and the keys come from the tty.
r = Rim(shell='printf "one\\ntwo\\n" | RIM -')
r.pump(0.5)
check("rim - reads the text on stdin", r.ask("getline(1)") == "one")
r.send(b"dd")
r.pump(0.3)
check("rim - gets keys from the tty", r.ask("getline(1)") == "two")
r.send(b"ix")
r.pump(0.2)
r.send(b"\x1b")
r.pump(0.4)
check("rim - resolves a lone ESC", r.ask("mode()") == "n")
r.quit()

shutil.rmtree(home, ignore_errors=True)
sys.exit(1 if failures else 0)
