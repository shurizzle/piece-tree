#!/usr/bin/env python3
"""A UI of Neovim in Python, stdlib only: `nvim --embed`, msgpack-rpc, `nvim_ui_attach` with `ext_linegrid`, and the grid the events
draw (`grid_line`, `grid_clear`, `grid_scroll`, `grid_resize`). It is what a terminal shows: the grids of floats composed over the
windows (`compose_line`), where `screenstring()` reads the grid under a cell (`ui_comp_get_grid_at_coord`).

`screen(nvim, script, rows=24, cols=80)` sources `script` (a file) in a fresh Neovim and gives the rows once it is idle: the text and,
after a `|`, a letter per cell for its attribute, the letters given as the attributes come (as `Scr()` of the corpora does).
"""
import os, select, struct, subprocess, time


def pack(o):
    if o is None:
        return b"\xc0"
    if o is True:
        return b"\xc3"
    if o is False:
        return b"\xc2"
    if isinstance(o, int):
        if 0 <= o < 128:
            return bytes([o])
        if -32 <= o < 0:
            return struct.pack("b", o)
        return b"\xd3" + struct.pack(">q", o)
    if isinstance(o, str):
        b = o.encode()
        return (bytes([0xA0 | len(b)]) if len(b) < 32 else b"\xdb" + struct.pack(">I", len(b))) + b
    if isinstance(o, (list, tuple)):
        return (bytes([0x90 | len(o)]) if len(o) < 16 else b"\xdd" + struct.pack(">I", len(o))) + b"".join(pack(x) for x in o)
    if isinstance(o, dict):
        return (bytes([0x80 | len(o)]) if len(o) < 16 else b"\xdf" + struct.pack(">I", len(o))) + b"".join(pack(k) + pack(v) for k, v in o.items())
    raise TypeError(o)


class Unpacker:
    def __init__(self):
        self.buf = b""

    def feed(self, data):
        self.buf += data

    def take(self):
        """The next whole object, or None (and nothing taken) when it is not all there yet."""
        try:
            o, n = self._obj(0)
        except IndexError:
            return None
        self.buf = self.buf[n:]
        return [o]

    def _obj(self, i):
        b = self.buf
        t = b[i]
        if t < 0x80:
            return t, i + 1
        if t >= 0xE0:
            return t - 256, i + 1
        if 0x80 <= t <= 0x8F:
            return self._map(i + 1, t & 15)
        if 0x90 <= t <= 0x9F:
            return self._arr(i + 1, t & 15)
        if 0xA0 <= t <= 0xBF:
            return self._str(i + 1, t & 31)
        fixed = {0xC0: None, 0xC2: False, 0xC3: True}
        if t in fixed:
            return fixed[t], i + 1
        sizes = {0xCC: ">B", 0xCD: ">H", 0xCE: ">I", 0xCF: ">Q", 0xD0: ">b", 0xD1: ">h", 0xD2: ">i", 0xD3: ">q", 0xCA: ">f", 0xCB: ">d"}
        if t in sizes:
            f = sizes[t]
            n = struct.calcsize(f)
            if i + 1 + n > len(b):
                raise IndexError
            return struct.unpack(f, b[i + 1:i + 1 + n])[0], i + 1 + n
        lens = {0xD9: (">B", "s"), 0xDA: (">H", "s"), 0xDB: (">I", "s"), 0xC4: (">B", "b"), 0xC5: (">H", "b"), 0xC6: (">I", "b"),
                0xDC: (">H", "a"), 0xDD: (">I", "a"), 0xDE: (">H", "m"), 0xDF: (">I", "m")}
        if t in lens:
            f, kind = lens[t]
            n = struct.calcsize(f)
            if i + 1 + n > len(b):
                raise IndexError
            ln = struct.unpack(f, b[i + 1:i + 1 + n])[0]
            j = i + 1 + n
            if kind == "s":
                return self._str(j, ln)
            if kind == "b":
                if j + ln > len(b):
                    raise IndexError
                return b[j:j + ln], j + ln
            return self._arr(j, ln) if kind == "a" else self._map(j, ln)
        exts = {0xD4: 1, 0xD5: 2, 0xD6: 4, 0xD7: 8, 0xD8: 16}
        if t in exts:
            n = exts[t]
            if i + 2 + n > len(b):
                raise IndexError
            data = b[i + 2:i + 2 + n]
            return int.from_bytes(data, "big", signed=True), i + 2 + n
        if t in (0xC7, 0xC8, 0xC9):
            f = {0xC7: ">B", 0xC8: ">H", 0xC9: ">I"}[t]
            n = struct.calcsize(f)
            ln = struct.unpack(f, b[i + 1:i + 1 + n])[0]
            j = i + 2 + n
            if j + ln > len(b):
                raise IndexError
            return int.from_bytes(b[j:j + ln], "big", signed=True), j + ln
        raise ValueError("msgpack type %#x" % t)

    def _str(self, i, n):
        if i + n > len(self.buf):
            raise IndexError
        return self.buf[i:i + n].decode("utf-8", "replace"), i + n

    def _arr(self, i, n):
        out = []
        for _ in range(n):
            o, i = self._obj(i)
            out.append(o)
        return out, i

    def _map(self, i, n):
        out = {}
        for _ in range(n):
            k, i = self._obj(i)
            v, i = self._obj(i)
            out[k] = v
        return out, i


class UI:
    def __init__(self, nvim, rows, cols, cwd=None, args=()):
        self.p = subprocess.Popen([nvim, "--embed", "-u", "NONE", "-i", "NONE", "-n", "--noplugin", *args], stdin=subprocess.PIPE, stdout=subprocess.PIPE, cwd=cwd)
        self.un = Unpacker()
        self.msgid = 0
        self.rows, self.cols = rows, cols
        self.grid = [[(" ", 0)] * cols for _ in range(rows)]
        self.last = time.time()

    def send(self, method, args):
        self.msgid += 1
        self.p.stdin.write(pack([0, self.msgid, method, args]))
        self.p.stdin.flush()
        return self.msgid

    def pump(self, t):
        """Reads events for `t` seconds after the last one came (the screen is idle)."""
        fd = self.p.stdout.fileno()
        while True:
            r, _, _ = select.select([fd], [], [], 0.05)
            if r:
                data = os.read(fd, 1 << 16)
                if not data:
                    return
                self.un.feed(data)
                while True:
                    o = self.un.take()
                    if o is None:
                        break
                    self.handle(o[0])
                self.last = time.time()
            elif time.time() - self.last > t:
                return

    def handle(self, msg):
        if msg[0] != 2 or msg[1] != "redraw":
            return
        for ev in msg[2]:
            name, calls = ev[0], ev[1:]
            for a in calls:
                if name == "grid_resize" and a[0] == 1:
                    self.cols, self.rows = a[1], a[2]
                    self.grid = [[(" ", 0)] * self.cols for _ in range(self.rows)]
                elif name == "grid_clear" and a[0] == 1:
                    self.grid = [[(" ", 0)] * self.cols for _ in range(self.rows)]
                elif name == "grid_line" and a[0] == 1:
                    _, row, col, cells = a[:4]
                    hl = 0
                    for c in cells:
                        text = c[0]
                        if len(c) > 1:
                            hl = c[1]
                        rep = c[2] if len(c) > 2 else 1
                        for _ in range(rep):
                            if col < self.cols:
                                self.grid[row][col] = (text, hl)
                            col += 1
                elif name == "grid_scroll" and a[0] == 1:
                    _, top, bot, left, right, rows = a[:6]
                    old = [r[:] for r in self.grid]
                    for r in range(top, bot):
                        src = r + rows
                        if top <= src < bot:
                            self.grid[r][left:right] = old[src][left:right]

    def screen(self):
        seen = {}
        out = []
        for row in self.grid:
            text = "".join(t for t, _ in row)
            att = "".join(chr(65 + seen.setdefault(h, len(seen))) for _, h in row)
            out.append(text + "|" + att)
        return out

    def close(self):
        self.p.kill()
        self.p.wait()


def screen(nvim, script, rows=24, cols=80, cwd=None, keys=None, mouse=None, args=(), actions=None):
    """`keys` (as `nvim_input()` takes them) are typed after the script, one at a time, the screen idle after each. `mouse` events
    (the arguments of `nvim_input_mouse()` but the grid: button, action, modifier, row, col) come after, 0.1 seconds apart (presses on one
    cell are a double click). `actions` (a list of ("key", keys) / ("mouse", button, action, modifier, row, col)) runs instead, in order.
    `args` go to `nvim` after its own."""
    ui = UI(nvim, rows, cols, cwd, args)
    try:
        ui.send("nvim_ui_attach", [cols, rows, {"ext_linegrid": True, "rgb": False}])
        ui.pump(0.3)
        ui.send("nvim_command", ["source " + script])
        ui.pump(0.5)
        if actions is not None:
            for a in actions:
                if a[0] == "key":
                    ui.send("nvim_input", [a[1]])
                    ui.pump(0.3)
                else:
                    _, b, act, m, r, c = a
                    ui.send("nvim_input_mouse", [b, act, m, 0, r, c])
                    ui.pump(0.1)
            if any(a[0] == "mouse" for a in actions):
                ui.pump(0.5)
            return ui.screen()
        for k in keys or []:
            ui.send("nvim_input", [k])
            ui.pump(0.3)
        # A pause between the events, as a terminal has: events that come at once are merged by the input queue (a drag right
        # after its press is lost). Two presses on one cell within 'mousetime' are still a double click.
        for b, a, m, r, c in mouse or []:
            ui.send("nvim_input_mouse", [b, a, m, 0, r, c])
            ui.pump(0.1)
        if mouse:
            ui.pump(0.5)
        return ui.screen()
    finally:
        ui.close()
