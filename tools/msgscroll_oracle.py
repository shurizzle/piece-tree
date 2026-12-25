#!/usr/bin/env python3
"""Records what Neovim shows when the messages of one command scroll the screen up (`msg_puts_display` and `msg_start` set
`need_wait_return` when they scroll, `msg_check` when a row runs into the shown command; `wait_return` once the command is over), as
`crates/rim/src/editor/msgscroll.cases`.

Usage: python3 -I tools/msgscroll_oracle.py crates/rim/src/editor/msgscroll.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80), its `"key` lines typed after it, and all
24 rows are recorded (the format of `tools/float_oracle.py`); the test `message_scroll_draws_as_neovim_does` replays them in rim.
`state('s')` is `msg_scrolled` in the middle of the command. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim, nvim_ui, visual_oracle as V

X50, X90, X170 = 'repeat("x", 50)', 'repeat("x", 90)', 'repeat("x", 170)'
CMDS = [
    'echo "a"',
    'echo "a" | echo "b"',
    'echo "a" | echo state("s")',
    'echo "a" | echo "b" | echo state("s")',
    'echo "a" | echo "b" | echo "c"',
    'echo "a\\nb"',
    'echo "a\\nb" | echo state("s")',
    'echo "a\\nb\\nc"',
    'echon "a" | echon "b"',
    'echo "a" | echon "b"',
    'echo "a" | echo ""',
    'echo "" | echo "a"',
    f'echo {X50}',
    f'echo {X90}',
    f'echo {X170}',
    f'echo {X90} | echo state("s")',
    f'echo "a" | echo {X90}',
    'echomsg "a" | echomsg "b"',
    'echoerr "a"',
    'echo "a" | echoerr "b"',
    'ls',
    'ls | echo state("s")',
    'call F()',
    'call nosuch()',
    'echo "a" | redraw | echo "b"',
    'echo "a\\nb" | redraw | echo "c"',
    f'echo {X90} | redraw | echo state("s")',
]
# The messages of a write (`buf_write`: `msg_scroll` off with 'shortmess' `O` for `filemess`, off for the written message, back after;
# `check_mtime`, the errors). Each case runs in an empty directory of its own (`"cwd`: the replay makes one too).
WRITES = [
    'w f',
    'echo "a" | w f',
    'w f | echo "a"',
    'echo "a\\nb" | w f',
    f'echo {X90} | w f',
    'w f | w g',
    'w f | w g | w h',
    'w f | w! f',
    'w f | w f',
    'w f | w >> f',
    'w f | 1w! f',
    'set shm-=O | w f',
    'set shm-=O | echo "a" | w f',
    'set shm-=O | w f | w g',
    'sav f',
    'sav f | up',
    'sav f | call setline(1, "x") | up',
    'sav f | call setline(1, "x") | w | echo state("s")',
    'up',
    'w',
    'w nosuchdir/f',
    'echo "a" | w nosuchdir/f',
    'w f | w nosuchdir/g',
]
CASES = []
for ch in ["", "set cmdheight=2", "set cmdheight=3"]:
    for c in CMDS:
        CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])", "func F()", "echo 'one'", "call nosuch()", "echo 'two'", "endfunc"] + ([ch] if ch else []) + [f'"key :{c}<CR>'])
for ch in ["", "set cmdheight=2", "set cmdheight=3"]:
    for c in WRITES:
        CASES.append(['"cwd', "set termguicolors", "call setline(1, ['alpha', 'beta'])"] + ([ch] if ch else []) + [f'"key :{c}<CR>'])


def run(lines):
    actions = [("key", l[len('"key '):]) for l in lines if l.startswith('"key ')]
    with tempfile.TemporaryDirectory() as d:
        d = os.path.realpath(d)
        # The case file lives apart from the directory the case runs in: a write case sees an empty one.
        path = os.path.join(d, "case.vim")
        open(path, "w").write("\n".join(lines) + "\n")
        run_dir = os.path.join(d, "run")
        os.mkdir(run_dir)
        return nvim_ui.screen(oracle_nvim.NVIM, path, cwd=run_dir, actions=actions)


def job(lines):
    # Twice: a case is kept when both agree.
    a, b = run(lines), run(lines)
    if any("NVIM v" in r for r in a):
        return None
    return (lines, a) if a == b else None


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
