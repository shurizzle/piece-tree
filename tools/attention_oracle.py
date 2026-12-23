#!/usr/bin/env python3
"""Records what Neovim shows for the ATTENTION prompt of an existing swap file (`findswapname`: `E325`, `attention_message`, the
`do_dialog` of its buttons) and after the key that answers it, as `crates/rim/src/editor/attention.cases`.

Usage: python3 -I tools/attention_oracle.py crates/rim/src/editor/attention.cases
Each case makes `f.txt` and a swap file `.f.txt.swp` of a session that is gone (block 0 of `swap_neovim.swp` with the user `user`, the
host `host`, the file name `~/f.txt` and a process ID that runs or not; the file from 2020, the swap file a minute old), sources `set updatecount=200 directory=.` and
the command that opens `f.txt` (`:edit`, or `:badd` and `:buffer`/`:sbuffer`) in a fresh `nvim --embed` (`shortmess+=I`: no intro) with a UI attached (`tools/nvim_ui.py`, 24x80), types the keys one at a time and records the
24 rows. The owner of the swap file and the dates are the machine's: they are written `@OWNER@` and `@DATE@` (one attribute letter each);
the directory of the case (the full name of `f.txt` in the messages of a recovery) is `DIR_LEN` characters long, written as as many `@`,
and the test `attention_prompt_draws_as_neovim_does` writes its own rows the same way. One case per line: the process ID, the keys,
the rows and the command, separated by a Tab, joined by `¦` and escaped as `tools/visual_oracle.py` does. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, re, shutil, struct, sys, tempfile, time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import nvim_ui, visual_oracle as V

NVIM = oracle_nvim.NVIM
HERE = os.path.dirname(os.path.abspath(__file__))
TEMPLATE = os.path.join(HERE, "..", "crates", "rim", "src", "editor", "script", "cases", "swap_neovim.swp")
# The file is older than the swap file (no `NEWER than swap file!`); the swap file is from after the boot, else
# `swapfile_proc_running` knows no process of it can run.
FILE_MTIME = 1600000000
SWAP_MTIME = int(time.time()) - 60
# 99999 runs nowhere (macOS stops at 99998); 1 always runs (`kill` gives EPERM): `(STILL RUNNING)`, no `(D)elete it`.
PIDS = [99999, 1]
KEYS = [[], ["o"], ["O"], ["e"], ["d"], ["q"], ["a"], ["<Esc>"], ["<CR>"], ["x"], ["x", "e"], ["r"], ["<Esc>", "<CR>"], ["r", "<CR>"], ["r", "<CR>", "<CR>"], ["r", "<CR>", "<CR>", "<CR>"]]
SCRIPT = ["set updatecount=200 directory=."]
# The command that opens `f.txt`: `:edit` (`do_ecmd`), and `:buffer`/`:sbuffer` of a buffer not loaded yet (`goto_buffer`).
CMDS = ["edit f.txt", "badd f.txt | buffer f.txt", "badd f.txt | sbuffer f.txt"]
# The length of the directory of a case: the same on every machine, the messages wrap at the same place.
DIR_LEN = 96
CMD_KEYS = {CMDS[1]: [[], ["o"], ["q"], ["a"], ["r"]], CMDS[2]: [["o"], ["q"]]}


def swap_bytes(pid):
    b = bytearray(open(TEMPLATE, "rb").read())
    b[24:28] = struct.pack("<I", pid)
    b[28:68] = b"user".ljust(40, b"\0")
    b[68:108] = b"host".ljust(40, b"\0")
    b[108:172] = b"~/f.txt".ljust(64, b"\0")
    return bytes(b)


def tokens(row):
    """`text|attrs` with the owner and the dates as one-cell tokens."""
    text, att = row.split("|", 1)
    for pat, tok in ((r"owned by: (\S+)", "@OWNER@"), (r"dated: (.{24})", "@DATE@")):
        m = re.search(pat, text)
        if m and not m.group(1).startswith("@"):
            s, e = m.span(1)
            text = text[:s] + tok + text[e:]
            att = att[:s] + att[s] * len(tok) + att[e:]
    return text + "|" + att


def mask_dir(rows, d):
    """The rows with `d` written as `@`s, also where it wraps from a row to the next."""
    texts = [r.split("|", 1) for r in rows]
    flat = "".join(t for t, _ in texts).replace(d, "@" * len(d))
    w = len(texts[0][0])
    return [flat[i * w:(i + 1) * w] + "|" + a for i, (_, a) in enumerate(texts)]


def job(case):
    pid, keys, cmd = case
    tmp = tempfile.mkdtemp(prefix="rim-attention-", dir=os.path.realpath(tempfile.gettempdir()))
    assert len(tmp) < DIR_LEN
    d = tmp.ljust(DIR_LEN, "x")
    os.rename(tmp, d)
    try:
        open(os.path.join(d, "f.txt"), "w").write("alpha\nbeta\ngamma\n")
        open(os.path.join(d, ".f.txt.swp"), "wb").write(swap_bytes(pid))
        os.utime(os.path.join(d, "f.txt"), (FILE_MTIME, FILE_MTIME))
        os.utime(os.path.join(d, ".f.txt.swp"), (SWAP_MTIME, SWAP_MTIME))
        path = os.path.join(d, "case.vim")
        open(path, "w").write("\n".join(SCRIPT + [cmd]) + "\n")
        # No intro (rim has one of its own): the rows the prompt leaves are the empty window.
        rows = mask_dir(nvim_ui.screen(NVIM, path, cwd=d, keys=keys, args=["--cmd", "set shortmess+=I"]), d)
    finally:
        shutil.rmtree(d)
    return (pid, keys, [tokens(r) for r in rows], cmd)


if __name__ == "__main__":
    cases = [(p, k, CMDS[0]) for p in PIDS for k in KEYS if p == PIDS[0] or k in ([], ["d"], ["q"])]
    cases += [(PIDS[0], k, c) for c in CMDS[1:] for k in CMD_KEYS[c]]
    with ThreadPoolExecutor(6) as ex:
        a = list(ex.map(job, cases))
        b = list(ex.map(job, cases))
    # A case is kept when two runs agree (a slow machine can be caught before the screen is idle).
    res = [x for x, y in zip(a, b) if x == y]
    open(sys.argv[1], "w").write("".join("\t".join([str(p), "¦".join(V.esc(k) for k in keys), "¦".join(V.esc(x) for x in rows), cmd]) + "\n" for p, keys, rows, cmd in res))
    print(len(res), "of", len(cases))
