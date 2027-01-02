#!/usr/bin/env python3
"""Checks `rim`'s terminal side in a real pty (what the unit tests cannot reach): mouse reporting
on at start, `:set mouse=` turning it off and on, its suspension while the clipboard is read, a
clipboard answer with mouse reports before it, `:!cmd`, `Ctrl-Z` (stop, continue, set up again), the reset at exit, and
'background' from the terminal's color (answers at startup and later, theme updates of mode 2031, `E1568`, `NVIM_NOTTYFAST`).

    cargo build -p rim && python3 -I tools/pty_check.py target/debug/rim [file]
"""
import base64
import fcntl
import os
import pty
import re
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
# A short name: the status row (a window always has one, as in Neovim) shows `Ln N, Col N` after it, in 60 columns.
path = sys.argv[2] if len(sys.argv) > 2 else tempfile.mkstemp(dir="/tmp")[1]
# A home of its own, with a file under it: `:e ~/...` and `home_replace` need one, and the temp
# directory of the machine is not under it here. Short names: the status row has `Ln N, Col N` after the name.
home = tempfile.mkdtemp(dir="/tmp")
with open(os.path.join(home, ".rimpty"), "w") as f:
    f.write("RIMPTYOK\n")
noeol = os.path.join(home, ".rimnoeol")
with open(noeol, "w") as f:
    f.write("NOEOL")
pid, fd = pty.fork()
if pid == 0:
    os.environ["XDG_CONFIG_HOME"] = "/nonexistent"
    os.environ["HOME"] = home
    os.execv(exe, [exe, path])
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 20, 60, 0, 0))
seen = b""
dsr_tail = b""


def pump(t):
    """Reads what rim writes for `t` seconds; returns it."""
    global seen, dsr_tail
    out, end = b"", time.time() + t
    while time.time() < end:
        if select.select([fd], [], [], 0.05)[0]:
            try:
                data = os.read(fd, 65536)
            except OSError:
                break
            dsr_tail = answer_dsr(fd, dsr_tail, data)
            out += data
    seen += out
    return out


def send(b):
    os.write(fd, b)


failures = []


def check(name, ok):
    print(("ok   " if ok else "FAIL ") + name)
    if not ok:
        failures.append(name)


on, off = b"\x1b[?1002h", b"\x1b[?1002l"
# rim asks the terminal for its colors first: no color comes here, the status report answered (`answer_dsr`) ends the wait.
start = b""
for _ in range(8):
    start += pump(0.5)
    if on in start:
        break
check("mouse reporting on at start", on in start)
send(b":set mouse=\r")
check("`:set mouse=` turns it off", off in pump(0.4))
send(b":set mouse=a\r")
check("`:set mouse=a` turns it on", on in pump(0.4))
send(b'"+p')
out = pump(0.2)
check("reporting off while the clipboard is read", off in out and b"\x1b]52;c;?" in out)
send(b"\x1b[<0;5;2M\x1b[<0;5;2m" + b"\x1b]52;c;" + base64.b64encode(b"CLIP\n") + b"\x07")
out = pump(1.0)
check("mouse reports before the answer do not spoil it", b"CLIP" in out)
check("reporting on again afterwards", on in out)
# The pop-up menu: a right press opens it (the terminal is asked for the pointer without a button, `?1003h`), the pointer over a row
# selects it, a click on it runs it, and `?1003l` with the button reporting again follows.
send(b":call setline(1, ['one two', 'three', 'four'])\r")
pump(0.4)
send(b"\x1b[<2;5;1M\x1b[<2;5;1m")
out = pump(0.6)
check("a right click asks for the pointer and draws the menu", b"\x1b[?1003h" in out and b"Select All" in out and b"Paste" in out)
send(b"\x1b[<35;6;5M")
out = pump(0.4)
send(b"\x1b[<0;6;5M\x1b[<0;6;5m")
out = pump(0.6)
check("a click on Select All runs it and ends the pointer reports", b"\x1b[?1003l\x1b[?1002h" in out and b"VISUAL LINE" in out.upper().replace(b"-- ", b""))
send(b"\x1b")
pump(0.3)
# `:e ~/file`: the `~` is expanded (the file is read, not an empty buffer) and the name comes back
# as `~/...` in the `Ctrl+G` message (`home_replace`).
send(b":e ~/.rimpty\r")
check("`:e ~/file` opens the file", b"RIMPTYOK" in pump(0.6))
send(b"\x07")
check("Ctrl+G shows the name with `~`", b"~/.rimpty" in pump(0.4))
# The file ends with a line break: that is not a line of its own (Neovim's buffer has 1).
send(b"G:redraw!\r")
out = pump(0.6)
check("a file ending with a newline has no extra line", b"1,1" in out and b"2,1" not in out)
# `'fixendofline'` (default): a write ends the file with a line break even when it had none.
send(b":e ~/.rimnoeol\r")
pump(0.4)
send(b":w\r")
pump(0.6)
check("a write adds the last line break", open(noeol, "rb").read() == b"NOEOL\n")
# `:set nofixeol`: the break is left to `'endofline'`, so a file without one keeps none.
with open(noeol, "w") as f:
    f.write("NOEOL")
send(b":e ~/.rimnoeol\r")
pump(0.4)
send(b":set nofixeol\r")
pump(0.3)
send(b":w\r")
pump(0.6)
check("`:set nofixeol` keeps a file without its last break", open(noeol, "rb").read() == b"NOEOL")
send(b":set fixeol\r")
pump(0.3)
# A `~user` there is no user for: the wildcard expansion Neovim does says `E79`.
send(b":e ~rim_no_such_user_pty/x\r")
check("`:e ~nosuchuser/x` says E79", b"E79: Cannot expand wildcards" in pump(0.6))
# A file that cannot be read is told when it is entered, a directory is an empty buffer: neither ends the editor.
noperm = os.path.join(home, "noperm")
open(noperm, "w").write("secret\n")
os.chmod(noperm, 0)
if os.geteuid() != 0:
    send(b":e " + noperm.encode() + b"\r")
    check("an unreadable file says [Permission Denied]", b"[Permission Denied]" in pump(0.6))
os.chmod(noperm, 0o644)
send(b":set shortmess-=F\r:e " + home.encode() + b"\r")
check("a directory says it is one", b"is a directory" in pump(0.6))
# A control char is drawn as `^A`, as Neovim does (in `SpecialKey`: the colors between the cells are left out).
send(b":call setline(1, \"a\\x01b\")\r")
check("a control char is drawn as ^A", b"a^Ab" in re.sub(rb"\x1b\[[0-9;:]*m|\x1b\(B", b"", pump(0.6)))
# `:!cmd` shows what the command wrote; a focus report is taken (and does nothing).
send(b"\x1b[I\x1b[O:!echo PTYBANG\r")
check("`:!cmd` shows its output", b"PTYBANG" in pump(0.8))
send(b"\r")
pump(0.3)
# `:q!` refuses while a hidden buffer has changes (`E162`), as Neovim does: `:qa!` leaves.
send(b":qa!\r")
check("reporting off at exit", off in pump(0.5))


def suspend_check():
    """`Ctrl-Z`: rim gives the terminal back, stops as a job, and sets it up again when it continues. A process group the kernel calls
    orphaned never stops (as in Neovim), so rim runs in a group of its own, the foreground one of the pty, under a session leader."""
    pid2, fd2 = pty.fork()
    if pid2 == 0:
        os.environ["XDG_CONFIG_HOME"] = "/nonexistent"
        os.environ["HOME"] = home
        kid = os.fork()
        if kid == 0:
            os.setpgid(0, 0)
            os.execv(exe, [exe, path])
        os.setpgid(kid, kid)
        signal_ign = __import__("signal")
        signal_ign.signal(signal_ign.SIGTTOU, signal_ign.SIG_IGN)
        os.tcsetpgrp(0, kid)
        _, status = os.waitpid(kid, os.WUNTRACED)
        while os.WIFSTOPPED(status):
            # Stay alive as the shell would, and continue it when the parent writes a byte.
            os.read(0, 1) if False else time.sleep(0.2)
            _, status = os.waitpid(kid, os.WUNTRACED | os.WCONTINUED)
        os._exit(0)
    fcntl.ioctl(fd2, termios.TIOCSWINSZ, struct.pack("HHHH", 20, 60, 0, 0))

    tail2 = b""

    def pump2(t):
        nonlocal tail2
        out, end = b"", time.time() + t
        while time.time() < end:
            if select.select([fd2], [], [], 0.05)[0]:
                try:
                    data = os.read(fd2, 65536)
                except OSError:
                    break
                tail2 = answer_dsr(fd2, tail2, data)
                out += data
        return out

    got = b""
    for _ in range(8):
        got += pump2(0.5)
        if b"\x1b[?1002h" in got:
            break
    os.write(fd2, b"\x1a")
    out = pump2(1.0)
    check("Ctrl-Z gives the terminal back", b"\x1b[?1049l" in out and b"\x1b[?1004l" in out)
    # rim is the child of the pty's session leader: stopped when its state starts with `T`.
    def rim_proc():
        for line in os.popen("ps -ax -o pid=,ppid=,stat=").read().splitlines():
            f = line.split()
            if len(f) == 3 and int(f[1]) == pid2:
                return int(f[0]), f[2]
        return None, ""

    time.sleep(0.3)
    kid, state = rim_proc()
    check("Ctrl-Z stops rim as a job", state.startswith("T"))
    if state.startswith("T"):
        os.kill(kid, __import__("signal").SIGCONT)
        out = pump2(1.0)
        check("it sets the terminal up again when it continues", b"\x1b[?1049h" in out and b"\x1b[?1004h" in out)
        os.write(fd2, b":echo 'AFTERCONT'\r")
        # The pty echoes what is typed while rim is stopped, so an answer is not told from it by the text alone: the echo has the quote marks.
        check("and keeps working", b"AFTERCONT" in pump2(0.8).replace(b"'AFTERCONT'", b""))
    os.write(fd2, b":qa!\r")
    pump2(0.5)


suspend_check()


def background_check():
    """'background' from the terminal's color (`detect_background`): the answers at startup and later, the theme updates of mode
    2031, a value the user set, `E1568` when the status report is not answered, `NVIM_NOTTYFAST`."""

    def spawn(env, args=()):
        p, f = pty.fork()
        if p == 0:
            os.environ["XDG_CONFIG_HOME"] = "/nonexistent"
            os.environ["HOME"] = home
            os.environ.pop("NVIM_TEST", None)
            os.environ.update(env)
            os.execv(exe, [exe, *args])
        fcntl.ioctl(f, termios.TIOCSWINSZ, struct.pack("HHHH", 20, 60, 0, 0))
        return p, f

    class Term:
        """A terminal that answers what rim asks: `color` for `OSC 11`, the status report if `dsr`, mode 2031 off."""

        def __init__(self, fd, color, dsr):
            self.fd, self.color, self.dsr, self.out = fd, color, dsr, b""

        def pump(self, t):
            got, end = b"", time.time() + t
            while time.time() < end:
                if select.select([self.fd], [], [], 0.05)[0]:
                    try:
                        data = os.read(self.fd, 65536)
                    except OSError:
                        break
                    got += data
                    # Each query in the order it came, answered as a terminal does.
                    for m in re.finditer(rb"\x1b\]11;\?\x07|\x1b\[5n|\x1b\[\?2031\$p|\x1b\[c", data):
                        q = m.group()
                        if q.startswith(b"\x1b]11"):
                            os.write(self.fd, b"\x1b]11;" + self.color + b"\x07")
                        elif q == b"\x1b[5n" and self.dsr:
                            os.write(self.fd, b"\x1b[0n")
                        elif q.endswith(b"$p"):
                            os.write(self.fd, b"\x1b[?2031;2$y")
                        elif q == b"\x1b[c":
                            os.write(self.fd, b"\x1b[?62;4c")
            self.out += got
            return got

        def ask(self, expr):
            # The message row is cleared first: the screen update writes only the cells that changed.
            os.write(self.fd, b":echo ''\r")
            self.pump(0.3)
            os.write(self.fd, b":echo 'Q=' .. " + expr + b"\r")
            got = self.pump(0.6)
            m = re.search(rb"Q=(\w+)", got)
            return m.group(1) if m else None

    p, f = spawn({})
    t = Term(f, b"rgb:ffff/ffff/ffff", True)
    t.pump(2.0)
    check("a light terminal gives 'background' light at startup", t.ask(b"&bg") == b"light")
    check("and rim turns the theme updates on", b"\x1b[?2031h" in t.out)
    check("and gives no E1568", b"E1568" not in t.out)
    # The last one is the device attributes of the modes query, which Neovim forwards too.
    check("the replies are TermResponse", t.ask(b"(v:termresponse == \"\\e[?62;4c\")") == b"1")
    t.color = b"rgb:0/0/0"
    os.write(f, b"\x1b[?997;1n\x1b[?997;1n")
    t.pump(0.5)
    check("a theme update asks again and the new color counts", t.ask(b"&bg") == b"dark")
    check("one query for the notifications that come together", t.out.count(b"\x1b]11;?\x07") == 3)
    os.write(f, b":set bg=light\r")
    t.pump(0.3)
    t.color = b"rgb:0/0/0"
    os.write(f, b"\x1b[?997;1n")
    t.pump(0.5)
    check("a value the user set stays", t.ask(b"&bg") == b"light")
    os.write(f, b":qa!\r")
    t.pump(0.5)
    check("the theme updates are turned off at exit", b"\x1b[?2031l" in t.out)
    os.waitpid(p, 0)

    p, f = spawn({})
    t = Term(f, b"rgb:ffff/ffff/ffff", False)
    t.pump(2.0)
    check("no answer to the status report gives E1568", b"E1568: Terminal did not respond to DSR request" in t.out)
    os.write(f, b"\r:qa!\r")
    t.pump(0.5)
    os.waitpid(p, 0)

    # The groups and handlers `_core/defaults.lua` makes with a terminal, named as `nvim --clean` 0.13 names them there.
    vimenter = "let g:v = execute('au VimEnter')"
    p, f = spawn({"COLORTERM": "truecolor"}, ["-c", vimenter])
    t = Term(f, b"rgb:ffff/ffff/ffff", True)
    t.pump(2.0)
    check("a terminal gives no nvim.tty.attach", t.ask(b"exists('#nvim.tty.attach')") == b"0")
    check("and nvim.progress after nvim.tty.background",
          t.ask(b"(execute('augroup') =~ 'nvim.tty  nvim.tty.background  nvim.progress')") == b"1")
    check("the VimEnter handler of 'termguicolors' is Lua 82",
          t.ask(b"(g:v =~ 'nvim.tty  VimEnter\\n    \\*         <Lua 82: vim/_core/defaults:832>')") == b"1")
    check("the background handler is Lua 79", t.ask(b"(execute('au TermResponse') =~ '<Lua 79: vim/tty:37>')") == b"1")
    check("the Progress handler is Lua 86",
          t.ask(b"(execute('au Progress') =~ '<Lua 86: vim/_core/defaults:1108> \\[Display native progress bars\\]')") == b"1")
    check("nvim_get_autocmds() gives its description",
          t.ask(b"(nvim_get_autocmds({'group': 'nvim.progress'})[0].desc == 'Display native progress bars')") == b"1")
    echo = b":call nvim_echo([['x']], 0, {'kind': 'progress', 'source': 's', 'status': '%s'%s})\r"
    for status, percent, seq in [
        (b"running", b", 'percent': 40", b"\x1b]9;4;1;40\x1b\\"),
        (b"running", b"", b"\x1b]9;4;3\x1b\\"),
        (b"success", b", 'percent': 100", b"\x1b]9;4;0;0\x1b\\"),
    ]:
        os.write(f, echo % (status, percent))
        check(f"a {status.decode()} progress message writes {seq!r}", seq in t.pump(0.5))
    os.write(f, b":qa!\r")
    t.pump(0.5)
    os.waitpid(p, 0)

    p, f = spawn({"COLORTERM": "truecolor", "NVIM_NOTTYFAST": "1"}, ["-c", vimenter])
    t = Term(f, b"rgb:ffff/ffff/ffff", True)
    t.pump(2.0)
    # The first answer after a start without 'ttyfast' can come late.
    check("NVIM_NOTTYFAST counts no background handler",
          t.ask(b"((g:v =~ '<Lua 79: vim/_core/defaults:832>') + (execute('au Progress') =~ '<Lua 83: '))") == b"2")
    os.write(f, b":qa!\r")
    t.pump(0.5)
    os.waitpid(p, 0)

    p, f = spawn({"NVIM_NOTTYFAST": "1"})
    t = Term(f, b"rgb:ffff/ffff/ffff", False)
    t.pump(2.0)
    start = t.out.split(b"\x1b[?1049h")[0]
    check("NVIM_NOTTYFAST asks nothing at startup", b"\x1b]11;?" not in start and b"E1568" not in t.out)
    check("and 'ttyfast' is off", t.ask(b"&ttyfast") == b"0")
    os.write(f, b":qa!\r")
    t.pump(0.5)
    os.waitpid(p, 0)


background_check()
shutil.rmtree(home, ignore_errors=True)
sys.exit(1 if failures else 0)
