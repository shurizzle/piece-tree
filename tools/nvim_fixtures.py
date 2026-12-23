#!/usr/bin/env python3
"""Regenerates the Neovim fixtures under crates/rim/src/editor/script/cases/ that no corpus tool writes.

    python3 -I tools/nvim_fixtures.py [set_all] [blockhl] [wordclass] [swap] [shada]

No name: all of them. `NVIM` names the Neovim binary and `VIMRUNTIME` its runtime (default: the 0.13.0 build in
~/src/neovim-0.13.0).

- `set_all.nvim.txt`: `:set all` of `nvim -u NONE` in 80 columns (read back by `the_option_list_has_the_layout_of_neovim`).
- `blockhl.tsv`: the cells a Visual block highlights (`tools/block_highlight_probe.vim`, `screenattr()`).
- `wordclass.ranges`: the chars from U+0100 to U+2FFFF that Neovim keeps in a word with `a` (`tools/wordclass_probe.vim`).
- `swap_neovim*.swp`: the swap file of `nvim --clean` with `updatecount=200` after a command and `:preserve`. Block 0 gets
  the user `user`, the host `host`, the file name `~/f.txt` and the process ID 0 (the tests mask it, the ATTENTION oracle
  patches the same fields), so no name of the machine is kept.
- `shada_neovim.shada`: `:wshada` of variables, registers, patterns and histories (read by
  `neovim_shada_fixture_is_read_and_round_trips`).
"""
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
CASES = os.path.join(HERE, "..", "crates", "rim", "src", "editor", "script", "cases")
SRC = os.path.expanduser("~/src/neovim-0.13.0")
NVIM = os.environ.get("NVIM", os.path.join(SRC, "build", "bin", "nvim"))
RUNTIME = os.environ.get("VIMRUNTIME", os.path.join(SRC, "runtime"))


def run(args, cwd, env=None):
    e = dict(os.environ, VIMRUNTIME=RUNTIME, TMPDIR="/var/folders/x/T/", SHELL="/bin/sh")
    e.update(env or {})
    subprocess.run([NVIM, "--headless"] + args, cwd=cwd, env=e, check=True, timeout=900,
                   stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def set_all(d):
    run(["-u", "NONE", "-i", "NONE", "-n", "-c", "call writefile(split(execute('set all'), \"\\n\", 1), 'out')",
         "-c", "qa!"], d)
    return open(os.path.join(d, "out"), "rb").read()


def blockhl(d):
    run(["--clean", "-i", "NONE", "-n", "-S", os.path.join(HERE, "block_highlight_probe.vim"), "-c", "qa!"], d)
    return open(os.path.join(d, "probe2.out"), "rb").read()


def wordclass(d):
    run(["--clean", "-i", "NONE", "-n", "-S", os.path.join(HERE, "wordclass_probe.vim"), "-c", "qa!"], d)
    pairs = re.findall(r"\[(\d+), (\d+)\]", open(os.path.join(d, "cls.out")).read())
    return "".join(f"{a} {b}\n" for a, b in pairs).encode()


X30 = ("x" * 1000 + "\n") * 30
NUMBERED = "".join(f"{i:04}{'y' * 996}\n" for i in range(30))
# Name, text of f.txt, the commands before `:preserve`.
SWAPS = [
    ("", "alpha\nbeta\ngamma\n", []),
    ("_multiblock", X30, []),
    ("_ptrsplit", ("x" * 1000 + "\n") * 700, []),
    ("_edits", X30, ["call setline(2, 'REPLACED')", "call append(4, ['NEW1', 'NEW2'])",
                     "call deletebufline('%', 6, 7)", "call deletebufline('%', 10, 13)"]),
    ("_blockreuse", X30, ["call deletebufline('%', 5, 8)", "call append(4, ['NEW1', 'NEW2'])"]),
    ("_blockdelete", X30, ["call deletebufline('%', 9, 12)"]),
    ("_enter", NUMBERED, ["exe \"normal! 3G5|i\\<CR>\\<Esc>\""]),
    ("_join", NUMBERED, ["normal! 3GJ"]),
    ("_join3", NUMBERED, ["3,5join"]),
    ("_openb", NUMBERED, ["exe \"normal! 3Go\\<Esc>\""]),
    ("_opena", NUMBERED, ["exe \"normal! 3GO\\<Esc>\""]),
    ("_dd3", NUMBERED, ["normal! 3G3dd"]),
    ("_ddlast", NUMBERED, ["normal! Gdd"]),
]


def swap(d, text, cmds):
    open(os.path.join(d, "f.txt"), "w").write(text)
    args = ["--clean", "-i", "NONE", "--cmd", "set updatecount=200 directory=" + d, "f.txt"]
    for c in cmds + ["preserve", "call writefile(readblob('f.txt.swp'), 'out')", "qa!"]:
        args += ["-c", c]
    run(args, d)
    b = bytearray(open(os.path.join(d, "out"), "rb").read())
    b[24:28] = struct.pack("<I", 0)
    b[28:68] = b"user".ljust(40, b"\0")
    b[68:108] = b"host".ljust(40, b"\0")
    end = b.index(b"\0", 108)
    b[108:end] = bytes(end - 108)
    b[108:115] = b"~/f.txt"
    return bytes(b)


SHADA = [
    "let g:FOO = 'nvim-example' | let g:BLOB = 0z0102 | let g:low = 1",
    "call setreg('a', 'hello', 'c') | call setreg('b', ['one', 'two'], 'l') | call setreg('c', ['ab', 'cd'], 'b')",
    "call setline(1, 'x') | s/x/y/",
    "let @/ = 'searchpat' | nohlsearch",
    "call histdel('/') | call histdel(':')",
    "call histadd(':', 'echo hi') | call histadd('/', 'pat') | call histadd('/', 'x')",
    "call histadd('=', '1+1') | call histadd('@', 'ins') | call histadd('>', 'dbg')",
    "wshada! out",
    "qa!",
]


def shada(d):
    args = ["-u", "NONE", "-i", "NONE", "-n", "--cmd", "set shada=!,'10,<50,s10,%,f1"]
    for c in SHADA:
        args += ["-c", c]
    run(args, d)
    return open(os.path.join(d, "out"), "rb").read()


def main():
    names = sys.argv[1:] or ["set_all", "blockhl", "wordclass", "swap", "shada"]
    jobs = {
        "set_all": [("set_all.nvim.txt", set_all, ())],
        "blockhl": [("blockhl.tsv", blockhl, ())],
        "wordclass": [("wordclass.ranges", wordclass, ())],
        "swap": [(f"swap_neovim{n}.swp", swap, (t, c)) for n, t, c in SWAPS],
        "shada": [("shada_neovim.shada", shada, ())],
    }
    for name in names:
        for out, f, a in jobs[name]:
            d = os.path.realpath(tempfile.mkdtemp(prefix="rim-fixture-"))
            try:
                data = f(d, *a)
            finally:
                shutil.rmtree(d, ignore_errors=True)
            open(os.path.join(CASES, out), "wb").write(data)
            print(out, len(data))


if __name__ == "__main__":
    main()
