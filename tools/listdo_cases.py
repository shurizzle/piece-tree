#!/usr/bin/env python3
"""Writes the corpus `listdo`: `:argdo`, `:bufdo`, `:windo`, `:tabdo`, `:all`, `:sall`, `:ball`, `:sball`, `:argdedupe` and the split forms of the argument
list commands (`:sargument`, `:snext`, `:sNext`, `:sprevious`, `:srewind`, `:sfirst`, `:slast`): fixed cases, then random ones.

Usage: python3 -I tools/listdo_cases.py [seed] [count] > crates/rim/src/editor/script/cases/listdo.vim (seed 1, 150 random cases),
then record it with `tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""
import random
import sys

FILES = 'for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor'
# What a case ends with: the windows, their buffers and argument indexes, the current one, the jump list, the arguments.
STATE = ("echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]})"
         " argidx() argc() argv() bufname() line('.')")
JUMPS = "echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]"
LS = "echo execute('ls')"

FIXED = [
    # 'winfixbuf'
    ["set wfb", "split", "echo &wfb &g:wfb"],
    ["setlocal wfb", "new", "echo &wfb &g:wfb getwinvar(1, '&wfb') getwinvar(2, '&wfb')"],
    ["e a.x", "set wfb", "e b.x", "e a.x", "e", "enew", "echo bufname()"],
    ["e a.x", "set wfb", "e! b.x", "echo bufname() &wfb"],
    ["e a.x", "set wfb", "enew!", "echo bufname() &wfb"],
    ["e a.x", "e b.x", "set wfb", "b 1", "b! 1", "echo bufname()"],
    ["e a.x", "e b.x", "set wfb", "bnext", "sbuffer 1", "echo winnr('$') bufname()"],
    ["e a.x", "e b.x", "set wfb", "exe \"normal \\<C-^>\"", "echo bufname()"],
    ["e a.x", "mark A", "e b.x", "set wfb", "normal 'A", "echo bufname()"],
    ["args a.x b.x c.x", "set wfb", "next", "argument 3", "next!", "echo bufname() argidx()"],
    ["args a.x b.x c.x", "set wfb", "sargument 3", "echo winnr('$') bufname() &wfb"],
    ["args a.x b.x c.x", "set wfb", "argdo echo bufname() &wfb", "echo winnr('$')"],
    ["args a.x b.x c.x", "split", "set wfb", "argdo echo bufname() winnr()", "echo winnr('$')"],
    ["args a.x b.x c.x", "split", "setlocal wfb", "wincmd w", "setlocal wfb", "argdo echo bufname()", "echo winnr('$')"],
    ["e a.x", "split b.x", "set wfb", "windo echo winnr() bufname()"],
    ["badd a.x", "badd b.x", "set wfb", "bufdo echo bufname()", "echo winnr('$')"],
    ["e a.x", "set wfb", "mkview! v.vim", "echo filter(readfile('v.vim'), 'v:val =~ \"wfb\\\\|winfixbuf\"')"],
    # 'eventignore' while buffers change
    ["args a.x b.x c.x", "noautocmd argdo echo &ei", "echo &ei"],
    ["args a.x b.x c.x", "set ei=all", "argdo echo &ei", "set ei=", "echo &ei"],
    ["badd a.x", "badd b.x", "noautocmd b 2", "echo &ei", "b 3", "echo &ei"],
    # the line `:ls` gives for a buffer a split left
    ["args b.x e.y", "split d.x", "sargument 2"],
    ["args b.x e.y", "split d.x", "split e.y"],
    ["args b.x e.y", "split d.x", "wincmd j", "sargument 2"],
    ["args b.x e.y", "split d.x", "split", "e e.y"],
    # `:argdo`
    ["args a.x b.x c.x", "argdo echo bufname() argidx() line('.')"],
    ["args a.x b.x c.x", "2,3argdo echo bufname()"],
    ["args a.x b.x c.x", "3argdo echo bufname()"],
    ["args a.x b.x c.x", "argdo echo bufname() | echo 'two'"],
    ["args a.x b.x c.x", "argdo echo &eventignore"],
    ["set ei=FileType", "args a.x b.x c.x", "argdo echo &eventignore", "echo &ei"],
    ["args a.x b.x c.x", "argdo normal! G"],
    ["args a.x b.x c.x", "argdo s/l/L/"],
    ["args a.x b.x c.x", "call setline(1, 'changed')", "argdo echo bufname()"],
    ["args a.x b.x c.x", "call setline(1, 'changed')", "argdo! echo bufname()"],
    ["set hidden", "args a.x b.x c.x", "call setline(1, 'changed')", "argdo echo bufname()"],
    ["args a.x b.x c.x", "split", "call setline(1, 'changed')", "argdo echo bufname()"],
    ["args a.x b.x c.x", "argdo echo nosuch"],
    ["args a.x b.x c.x", "try | argdo echo nosuch | catch | echo v:exception | endtry"],
    ["argdo echo 'none'"],
    ["args a.x b.x c.x", "argdo"],
    ["args a.x b.x c.x", "next", "argdo echo bufname()"],
    ["args a.x b.x c.x", "argdo argdelete"],
    ["args a.x b.x c.x", "argdo bwipe"],
    ["args a.x b.x c.x", "edit d.x", "argdo echo bufname()"],
    ["au BufEnter * echo 'enter' expand('<afile>')", "au BufLeave * echo 'leave' expand('<afile>')", "args a.x b.x", "argdo echo bufname()"],
    ["args a.x b.x c.x", "silent argdo echo bufname()"],
    ["args a.x b.x c.x", "argdo set ft=foo", "echo map(['a.x', 'b.x', 'c.x'], {_, b -> getbufvar(b, '&ft')})"],
    ["args a.x b.x c.x", "argdo if bufname() == 'b.x' | throw 'stop' | endif", "echo 'after'"],
    ["args a.x b.x c.x", "argdo echo getpos(\"''\")"],
    ["arglocal a.x b.x", "argdo echo bufname()"],
    ["args a.x b.x c.x", "$argdo echo bufname()"],
    ["args a.x b.x c.x", ".argdo echo bufname()"],
    ["args a.x b.x c.x", "argdo! edit d.x"],
    # `:bufdo`
    ["badd a.x", "badd b.x", "badd c.x", "bufdo echo bufnr() bufname()"],
    ["badd a.x", "badd b.x", "badd c.x", "2,3bufdo echo bufnr() bufname()"],
    ["badd a.x", "badd b.x", "badd c.x", "3bufdo echo bufnr() bufname()"],
    ["badd a.x", "badd b.x", "badd c.x", "call setbufvar('b.x', '&buflisted', 0)", "bufdo echo bufnr() bufname()"],
    ["badd a.x", "badd b.x", "badd c.x", "call setbufvar('a.x', '&buflisted', 0)", "2,2bufdo echo bufnr() bufname()"],
    ["badd a.x", "badd b.x", "badd c.x", "call setline(1, 'changed')", "bufdo echo bufnr()"],
    ["badd a.x", "badd b.x", "badd c.x", "call setline(1, 'changed')", "bufdo! echo bufnr()"],
    ["badd a.x", "badd b.x", "badd c.x", "bufdo bwipe"],
    ["badd a.x", "badd b.x", "badd c.x", "bufdo echo &ei"],
    ["badd a.x", "badd b.x", "badd c.x", "bufdo normal! G"],
    ["badd a.x", "badd b.x", "badd c.x", "bufdo if bufnr() == 2 | bwipe 3 | endif | echo bufnr()"],
    ["edit a.x", "badd b.x", "badd c.x", "bufdo echo bufnr() bufname()"],
    ["bufdo echo bufnr()"],
    # `:windo`
    ["edit a.x", "split b.x", "vsplit c.x", "windo echo winnr() bufname()"],
    ["edit a.x", "split b.x", "vsplit c.x", "2windo echo winnr() bufname()"],
    ["edit a.x", "split b.x", "vsplit c.x", "2,3windo echo winnr() bufname()"],
    ["edit a.x", "split b.x", "vsplit c.x", "windo close"],
    ["edit a.x", "split b.x", "vsplit c.x", "windo if winnr() == 1 | split | endif | echo winnr() winnr('$')"],
    ["edit a.x", "split b.x", "windo normal! G"],
    ["edit a.x", "split b.x", "windo echo &ei"],
    ["edit a.x", "split b.x", "call setline(1, 'changed')", "windo echo winnr()"],
    ["edit a.x", "let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})", "windo echo winnr() bufname()"],
    ["edit a.x", "let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2, 'focusable': 0})", "windo echo winnr() bufname()"],
    ["edit a.x", "let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2, 'hide': 1})", "windo echo winnr() bufname()"],
    ["au WinEnter * echo 'winenter' winnr()", "edit a.x", "split b.x", "windo echo winnr()"],
    # `:tabdo`
    ["tabdo echo 'tab' tabpagenr()"],
    ["2tabdo echo 'tab' tabpagenr()"],
    # `:argdedupe`
    ["args a.x b.x a.x ./a.x c.x b.x", "argdedupe", "args"],
    ["args a.x b.x a.x c.x", "last", "argdedupe", "echo argidx() argv()"],
    ["args a.x b.x a.x c.x", "3argument", "argdedupe", "echo argidx() argv()"],
    ["args a.x b.x a.x c.x", "argdedupe | echo argc()"],
    ["argdedupe x"],
    ["argdedupe"],
    # The split forms
    ["args a.x b.x c.x", "sargument 2"],
    ["args a.x b.x c.x", "2sargument"],
    ["args a.x b.x c.x", "snext"],
    ["args a.x b.x c.x", "2snext"],
    ["args a.x b.x c.x", "snext d.x e.y"],
    ["args a.x b.x c.x", "last", "sNext"],
    ["args a.x b.x c.x", "last", "sprevious"],
    ["args a.x b.x c.x", "last", "srewind"],
    ["args a.x b.x c.x", "sfirst"],
    ["args a.x b.x c.x", "slast"],
    ["args a.x b.x c.x", "call setline(1, 'changed')", "snext"],
    ["args a.x b.x c.x", "slast", "snext"],
    ["args a.x", "snext"],
    ["args a.x b.x c.x", "vertical snext"],
    # `:all` and `:sall`
    ["args a.x b.x c.x", "all"],
    ["args a.x b.x c.x", "sall"],
    ["args a.x b.x c.x", "2all"],
    ["args a.x b.x c.x", "all 2"],
    ["args a.x b.x c.x", "next", "all"],
    ["args a.x b.x c.x", "split d.x", "all"],
    ["args a.x b.x c.x", "vsplit", "all"],
    ["args a.x b.x c.x", "split c.x", "split b.x", "all"],
    ["args a.x b.x c.x", "split e.y", "call setline(1, 'changed')", "all"],
    ["args a.x b.x c.x", "split e.y", "call setline(1, 'changed')", "all!"],
    ["set hidden", "args a.x b.x c.x", "split e.y", "call setline(1, 'changed')", "all"],
    ["args a.x b.x c.x", "edit e.y", "all"],
    ["args a.x b.x c.x", "call setline(1, 'changed')", "all"],
    ["all"],
    ["args a.x b.x c.x d.x e.y", "all"],
    ["set lines=10", "args a.x b.x c.x d.x e.y", "all"],
    ["set lines=10 winheight=3", "args a.x b.x c.x d.x e.y", "all"],
    ["set noequalalways", "args a.x b.x c.x", "all"],
    ["au BufEnter * echo 'enter' expand('<afile>')", "au WinEnter * echo 'winenter' winnr()", "au BufLeave * echo 'leave' expand('<afile>')", "args a.x b.x c.x", "all"],
    ["args a.x b.x c.x", "split b.x", "all"],
    ["args a.x b.x c.x", "split b.x", "wincmd j", "all"],
    ["args a.x b.x c.x", "let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})", "all"],
    ["arglocal a.x b.x", "all"],
    ["args a.x b.x c.x", "all", "all"],
    # `:ball` and `:sball`
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "ball"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "sball"],
    ["edit a.x", "badd b.x", "badd c.x", "ball"],
    ["edit a.x", "set hidden", "edit b.x", "edit c.x", "ball"],
    ["edit a.x", "split b.x", "vsplit c.x", "ball"],
    ["edit a.x", "split b.x", "ball"],
    ["edit a.x", "split", "ball"],
    ["edit a.x", "call setline(1, 'changed')", "ball"],
    ["edit a.x", "call setline(1, 'changed')", "split c.x", "ball"],
    ["edit a.x", "call setline(1, 'changed')", "split c.x", "set nohidden", "ball"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "2ball"],
    ["edit a.x", "badd b.x", "badd c.x", "2ball"],
    ["edit a.x", "badd b.x", "badd c.x", "ball 2"],
    ["edit a.x", "badd b.x", "badd c.x", "1,2ball"],
    ["edit a.x", "badd b.x", "badd c.x", "ball!"],
    ["edit a.x", "badd b.x", "badd c.x", "ball x"],
    ["edit a.x", "ball"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 0)", "ball"],
    ["edit a.x", "split b.x", "split c.x", "ball"],
    ["edit a.x", "split b.x", "split c.x", "2ball"],
    ["edit a.x", "split b.x", "split c.x", "call setline(1, 'chg')", "2ball"],
    ["edit a.x", "split b.x", "split c.x", "call setline(1, 'chg')", "set nohidden", "2ball"],
    ["edit a.x", "let w = nvim_open_win(bufadd('d.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})", "ball"],
    ["edit a.x", "badd b.x", "badd c.x", "tab ball"],
    ["edit a.x", "badd b.x", "badd c.x", "2tab ball"],
    ["edit a.x", "badd b.x", "badd c.x", "sball +1"],
    ["edit a.x", "badd b.x", "badd c.x", "ball +1"],
    ["edit a.x", "badd b.x", "au WinEnter * echo 'winenter' winnr()", "au BufEnter * echo 'bufenter' bufname()", "au WinLeave * echo 'winleave' winnr()", "au BufLeave * echo 'bufleave' bufname()", "ball"],
    ["edit a.x", "badd b.x", "call setline(1, 'chg')", "split b.x", "call setline(1, 'bchg')", "ball"],
    ["edit a.x", "edit b.x", "badd c.x", "call setbufvar('a.x', '&buflisted', 1)", "ball"],
    ["edit a.x", "tabnew", "tabnew b.x", "ball"],
    ["edit a.x", "tabnew b.x", "tab ball"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "sball 1"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "0ball"],
    ["edit a.x", "badd b.x", "call setbufvar('b.x', '&buflisted', 1)", "ball 'x'"],
]

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
SETUP = ["", "", "set hidden", "split d.x", "vsplit", "edit e.y", "call setline(1, 'changed')", "next", "last", "arglocal a.x c.x",
         "badd e.y", "set nobuflisted"]
CMDS = ["argdo echo bufname() argidx()", "{r}argdo echo bufname()", "argdo! echo bufname()", "bufdo echo bufnr()", "{r}bufdo echo bufnr()",
        "windo echo winnr() bufname()", "{r}windo echo winnr()", "argdedupe", "all", "sall", "{n}all", "all!", "sargument {n}", "snext",
        "sNext", "slast", "sfirst", "{n}sargument", "argdo normal! j", "bufdo normal! G", "windo normal! G"]
random_cases = []
for _ in range(int(sys.argv[2]) if len(sys.argv) > 2 else 150):
    args = rng.sample(["a.x", "b.x", "c.x", "d.x", "e.y", "a.x"], rng.randint(1, 5))
    lines = [f"args {' '.join(args)}"]
    lines += [s for s in rng.sample(SETUP, rng.randint(0, 2)) if s]
    for _ in range(rng.randint(1, 2)):
        n = rng.randint(1, 4)
        r = rng.choice(["", f"{n}", f"{n},{n + rng.randint(0, 2)}", "%", "$"])
        lines.append(rng.choice(CMDS).format(n=n, r=r))
    random_cases.append(lines)

out = []
for lines in FIXED + random_cases:
    out.append("\n".join([FILES, *lines, STATE, JUMPS, LS]))
print('\n"---\n'.join(out))
