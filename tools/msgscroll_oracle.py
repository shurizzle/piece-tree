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
    # Output that ends with a line break leaves `msg_didout` off; `do_cmdline` turns it on again from the typed line
    # (`msg_didout_before_start`) before `wait_return`, so the prompt goes one row lower.
    'echo "a\\n"',
    'echo "a\\nb\\n"',
    'echo "a\\n" | echo "b"',
    'echon "a\\n"',
    'echo "a" | echon "\\n"',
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

# A command line typed at a hit-enter prompt (`wait_return` with `:`: `skip_redraw`, `cmdline_row = msg_row`): below the messages; when
# it writes nothing `update_screen` takes them away (`msg_scrolled` cleared), else they stay and the prompt comes again.
TYPED = [
    ['echo "a\\nb"', 'let x = 1'],
    ['echo "a\\nb"', 'echo "c"'],
    ['echo "a\\nb"', 'echo "c\\nd"'],
    ['echo "a\\nb"', 'call setline(1, "z")'],
    [f'echo {X90}', 'let x = 1'],
    [f'echo {X90}', f'let x = {X90}'],
    ['echo "a\\nb"', 'let x = 1', 'echo "c\\nd"'],
]
for t in TYPED:
    CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])"] + [f'"key :{c}<CR>' for c in t])
# The windows under messages that scrolled up show the last frame (`update_screen` is not called while a command line runs): a change
# of the buffer, of the window, of the cursor, and what `:redraw` drew in the middle of the line.
FROZEN = [
    ['call setline(1, "x") | echo "a\\nb"'],
    ['split | echo "a\\nb"'],
    ['vsplit | echo "a\\nb"'],
    ['split', 'wincmd j | echo "a\\nb"'],
    ['split', 'wincmd j | call setline(1, "x") | echo "a\\nb"'],
    ['enew | echo "a\\nb"'],
    ['2 | echo "a\\nb"'],
    ['normal! j | echo "a\\nb"'],
    ['call setline(1, "x") | redraw | echo "a\\nb"'],
    ['echo "a" | call setline(1, "x") | redraw | echo "b\\nc"'],
    ['split | redraw | call setline(1, "x") | echo "a\\nb"'],
    ['2 | redraw | 1 | echo "a\\nb"'],
]
for f in FROZEN:
    CASES.append(["set termguicolors", "set number relativenumber cursorline", "call setline(1, ['alpha', 'beta', 'gamma'])"] + [f'"key :{c}<CR>' for c in f])

# A line typed through `getcmdline` (`/`, `?`) leaves `msg_didout` on (`redrawcmd`); the echo of `do_search` clears it again
# (`gotocmdline`: `msg_start`), so whether its error (`emsg`: `msg_scroll` on) starts a row of its own depends on what came between.
SEARCHES = [
    ['/zz'],
    ['/beta'],
    ['?zz'],
    ['/zz', ':echo "a"'],
    [':echo "a"', '/zz'],
    [':echo "a\\nb"', '/zz'],
]
for ch in ["", "set cmdheight=0", "set cmdheight=2", "set shortmess+=S"]:
    for t in SEARCHES:
        CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])"] + ([ch] if ch else []) + [f'"key {c}<CR>' for c in t])
# The same command lines run from a mapping: the line is never drawn (`msg_didout` off when `do_cmdline` starts), the prompt is not
# pushed down.
MAPPED = ['echo "a\\n"', 'echo "a\\nb"', 'echo "a" <Bar> echo ""']
for ch in ["", "set cmdheight=0", "set cmdheight=2"]:
    for c in MAPPED:
        CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])", f"nnoremap X :{c}<CR>"] + ([ch] if ch else []) + ['"key X'])
# The same lines run from the command-line window and by `@:`: whether the line was drawn before `do_cmdline` started.
OTHER = [
    ['q:', 'iecho "a\\n"<Esc>', '<CR>'],
    ['q:', 'iecho "a\\n" <Bar> echo "b"<Esc>', '<CR>'],
    [':echo "a\\n"<CR>', '<CR>', '@:'],
]
for ch in ["", "set cmdheight=0", "set cmdheight=2"]:
    for t in OTHER:
        CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])"] + ([ch] if ch else []) + [f'"key {c}' for c in t])
# The error of a plain key (`"xp`: E353) and of the expression register (`"=`: the line typed through `getcmdline`, then its error or the
# error of `p`), with 'cmdheight' 0 the error rows count from `cmdline_row` below the status line.
KEYS = ['"xp', '"=1+<CR>p', '"=nosuch<CR>p']
for ch in ["", "set cmdheight=0", "set cmdheight=2"]:
    for c in KEYS:
        CASES.append(["set termguicolors", "call setline(1, ['alpha', 'beta'])"] + ([ch] if ch else []) + [f'"key {c}'])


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
    # Append only: the cases recorded already stay as they are, the new ones go at the end.
    have = set()
    if os.path.exists(sys.argv[1]):
        have = {l.split("\t", 1)[0] for l in open(sys.argv[1])}
    todo = [c for c in CASES if "¦".join(V.esc(x) for x in c) not in have]
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, todo) if r]
    open(sys.argv[1], "a").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(todo), "new")
