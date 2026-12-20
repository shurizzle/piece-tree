#!/usr/bin/env python3
"""Writes the corpus `bind`: 'scrollbind', 'cursorbind', 'scrollopt', `:syncbind` and the places that reset the binding
(`RESET_BINDING`): fixed cases, then random ones.

Usage: python3 -I tools/bind_cases.py [seed] [count] > crates/rim/src/editor/script/cases/bind.vim (seed 1, 200 random cases),
then record it with `tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""
import random
import sys

FILES = ('for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n),'
         ' \'f . " line " . v:val . repeat(" word", v:val % 23)\'), f) | endfor')
# What a case ends with: for each window its top line, cursor, leftcol and 'scrollbind'/'cursorbind', then the current window.
STATE = ("echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline,"
         " getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})")

TWO = ["set nowrap lines=20 columns=60", "e a.x", "vsplit b.x"]
THREE = ["set nowrap lines=24 columns=80", "e a.x", "split b.x", "vsplit c.x"]
BOTH = "windo set scrollbind"
CBOTH = "windo set cursorbind"

FIXED = [
    # the options
    ["echo &scb &crb &sbo &g:scb"],
    ["set scb crb", "split", "echo &scb &crb", "wincmd w", "echo &scb &crb"],
    ["setlocal scb", "split", "echo &scb &g:scb"],
    ["set sbo=", "echo &sbo", "set sbo=ver,hor,jump", "echo &sbo", "set sbo=foo"],
    ["set sbo=ver,ver", "echo &sbo", "set sbo+=hor", "echo &sbo", "set sbo-=ver", "echo &sbo"],
    ["set sbo=", "set sbo+=jump", "echo &sbo"],
    ["set sbo=VER"],
    # scrolling a bound window scrolls the others by as many lines
    TWO + [BOTH, "exe \"normal! 10\\<C-E>\""],
    TWO + [BOTH, "normal! 30G"],
    TWO + [BOTH, "normal! G"],
    TWO + [BOTH, "normal! Gzt"],
    TWO + [BOTH, "normal! G", "normal! gg"],
    TWO + [BOTH, "exe \"normal! \\<C-F>\""],
    TWO + [BOTH, "exe \"normal! 3\\<C-F>\""],
    TWO + [BOTH, "exe \"normal! \\<C-D>\""],
    TWO + [BOTH, "normal! 50Gzz"],
    TWO + [BOTH, "normal! 50Gzt", "exe \"normal! \\<C-Y>\\<C-Y>\""],
    TWO + [BOTH, "wincmd w", "normal! 40G"],
    TWO + [BOTH, "wincmd w", "normal! G"],
    TWO + [BOTH, "wincmd w", "normal! G", "normal! gg"],
    TWO + ["set scb", "normal! 40G"],
    TWO + ["set scb", "wincmd w", "normal! 40G"],
    TWO + [BOTH, "exe \"normal! 10\\<C-E>\"", "wincmd w", "exe \"normal! 5\\<C-E>\""],
    THREE + [BOTH, "normal! 25G"],
    THREE + [BOTH, "normal! G"],
    THREE + ["set scb", "wincmd w", "set scb", "normal! 20G"],
    THREE + [BOTH, "wincmd j", "set noscb", "wincmd k", "normal! 20G"],
    # :normal in one line, several commands
    TWO + [BOTH, "exe \"normal! 10\\<C-E>5\\<C-E>\""],
    TWO + [BOTH, "exe \"normal! 10\\<C-E>\"", "exe \"normal! 5\\<C-Y>\""],
    # Ex commands do not check (only Normal commands, Insert mode)
    TWO + [BOTH, "40", "echo line('w0')"],
    TWO + [BOTH, "40", "normal! l"],
    TWO + [BOTH, "call cursor(40, 1)", "normal! l"],
    TWO + [BOTH, "call winrestview({'topline': 30})", "normal! l"],
    # 'scrollopt'
    TWO + ["set sbo=", BOTH, "normal! 40G"],
    TWO + ["set sbo=hor", BOTH, "normal! 40G"],
    TWO + ["set sbo=ver,hor", BOTH, "normal! 40G"],
    TWO + ["set sbo=ver,hor", BOTH, "normal! 22G$"],
    TWO + ["set sbo=ver,hor", BOTH, "normal! 22G30zl"],
    TWO + ["set sbo=ver,hor", BOTH, "normal! 22G30zl", "normal! 10zh"],
    TWO + ["set sbo=hor", BOTH, "normal! 22G30zl"],
    TWO + ["set sbo=ver", BOTH, "normal! 22G30zl"],
    TWO + ["set sbo=ver,hor", BOTH, "normal! zL"],
    TWO + ["set sbo=ver,jump", BOTH, "normal! 40G", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver,jump", "set scb", "normal! 40G", "wincmd w", "set scb", "normal! l", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver", "set scb", "normal! 40G", "wincmd w", "set scb", "normal! l", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver,jump", "set scb", "normal! 70G", "wincmd w", "set scb", "normal! l", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver,jump", "set scb", "normal! 90G", "wincmd w", "set scb", "wincmd w", "normal! l", "wincmd w", "normal! l"],
    # the window lands past the end of the shorter buffer
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "wincmd w", "normal! 60G"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "wincmd w", "normal! 60G", "normal! 10G"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "wincmd w", "normal! 60G", "normal! gg"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "normal! G"],
    ["set nowrap lines=20 columns=60", "e d.x", "vsplit a.x", BOTH, "normal! G"],
    # setting 'scrollbind' takes the position as it is
    TWO + ["normal! 40G", "set scb", "wincmd w", "set scb", "normal! 10G", "wincmd w", "normal! l"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "normal! 20G", "set scb", "wincmd w", "exe \"normal! 2\\<C-E>\""],
    # :syncbind
    TWO + [BOTH, "syncbind"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "set scb", "syncbind"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "set scb", "wincmd w", "syncbind"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "set scb", "wincmd w", "syncbind", "normal! l"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "syncbind"],
    TWO + ["normal! 40G", "wincmd w", "normal! 30G", "syncbind"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "wincmd w", "normal! 80G", "syncbind"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", BOTH, "set so=2", "wincmd w", "normal! 80G", "syncbind"],
    TWO + [BOTH, "normal! 40G", "syncbind", "echo getjumplist()[1] len(getjumplist()[0])"],
    TWO + [BOTH, "syncbind | echo 'after'"],
    # windows of other tab pages do not follow
    TWO + [BOTH, "tab split", "set scb", "normal! 50G", "tabprevious"],
    # 'wrap' and folds count the virtual lines
    ["set lines=20 columns=40", "e a.x", "vsplit b.x", BOTH, "normal! 30G"],
    TWO + [BOTH, "wincmd w", "10,20fold", "wincmd w", "normal! 30Gzt"],
    TWO + [BOTH, "10,20fold", "normal! 30Gzt"],
    TWO + [BOTH, "wincmd w", "10,20fold", "normal! 30Gzt"],
    # the bound window is the same buffer
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", BOTH, "normal! 40G"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", BOTH, "normal! 40G", "wincmd w", "normal! G"],
    # :edit in a bound window: no sync for that command
    TWO + [BOTH, "normal! 20G", "e c.x", "normal! 10G"],
    TWO + [BOTH, "normal! 20G", "e c.x", "normal! 10G", "normal! 15G"],
    # Insert mode checks too
    TWO + [BOTH, "exe \"normal! 40GA x\\<Esc>\""],
    TWO + [BOTH, "exe \"normal! 40Go\\<C-O>zt\\<Esc>\""],
    TWO + [BOTH, "exe \"normal! Gonew\\<CR>more\\<Esc>\""],
    # Visual mode
    TWO + [BOTH, "exe \"normal! v40G\\<Esc>\""],
    TWO + [BOTH, "exe \"normal! Vjjj\""],
    # :windo
    TWO + [BOTH, "windo normal! 30G"],
    THREE + [BOTH, "windo normal! 30G"],
    TWO + [BOTH, "windo exe \"normal! 5\\<C-E>\""],
    # split keeps the binding without a file, not with one
    TWO + [BOTH, "split", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "split c.x", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "new", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "vnew", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "sview c.x", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "split", "normal! 40G"],
    TWO + [BOTH, CBOTH, "sbuffer 1", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "set swb=split", "sbuffer 1", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "args a.x b.x c.x", "sargument 3", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "args a.x b.x c.x", "sall", "windo echo &scb &crb"],
    TWO + [BOTH, CBOTH, "e c.x", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "exe \"normal! \\<C-W>n\"", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "exe \"normal! \\<C-W>s\"", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "exe \"normal! \\<C-W>^\"", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "pedit c.x", "wincmd P", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "call writefile(['c.x:2:x'], 'err.txt')", "cfile err.txt", "copen", "echo &scb &crb", "wincmd p", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "cexpr ['c.x:2:x']", "set swb=split", "cfirst", "echo winnr('$') &scb &crb"],
    TWO + [BOTH, CBOTH, "call writefile(['tag1\tc.x\t2'], 'tags')", "stag tag1", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "call writefile(['tag1\tc.x\t2'], 'tags')", "ptag tag1", "wincmd P", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "call writefile(['c.x'], 'f.txt')", "normal! ggOc.x", "exe \"normal! \\<C-W>f\"", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "call nvim_open_win(bufadd('c.x'), 1, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 3})", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "tab split", "echo &scb &crb"],
    TWO + [BOTH, CBOTH, "tabnew c.x", "echo &scb &crb"],
    # 'cursorbind'
    TWO + [CBOTH, "normal! 40G"],
    TWO + [CBOTH, "normal! 40G5l"],
    TWO + [CBOTH, "normal! 22G$"],
    TWO + [CBOTH, "normal! 70G"],
    TWO + [CBOTH, "normal! G"],
    TWO + [CBOTH, "normal! 22G$", "normal! j"],
    TWO + [CBOTH, "normal! 22G$", "normal! jj"],
    TWO + [CBOTH, "normal! 22G20|"],
    TWO + [CBOTH, "normal! 30G30zl"],
    TWO + [CBOTH, "wincmd w", "normal! 55G"],
    THREE + [CBOTH, "normal! 25G3w"],
    THREE + ["set crb", "wincmd j", "set crb", "normal! 25G"],
    TWO + ["set crb", "normal! 25G"],
    TWO + [CBOTH, BOTH, "normal! 40G"],
    TWO + [CBOTH, BOTH, "normal! 40G", "wincmd w", "normal! 10G"],
    TWO + [CBOTH, BOTH, "normal! G"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", CBOTH, "wincmd w", "normal! 40G"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x", CBOTH, "wincmd w", "normal! 3G$"],
    TWO + [CBOTH, "exe \"normal! 40GA x\\<Esc>\""],
    TWO + [CBOTH, "exe \"normal! 20GA\\<Right>\\<Esc>\""],
    TWO + [CBOTH, "exe \"normal! 40Gv5j\\<Esc>\""],
    TWO + [CBOTH, "40", "echo getcurpos(win_getid(2))[1]"],
    TWO + [CBOTH, "40", "normal! l"],
    TWO + [CBOTH, "windo normal! 30G"],
    TWO + [CBOTH, "normal! 40G", "wincmd w", "normal! k"],
    # the 'cursorbind' of a window with a different text
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['é' . repeat('x', 20), 'b', 'c'])", CBOTH, "wincmd w", "normal! 1G5l"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['日本語の文', 'b', 'c'])", CBOTH, "wincmd w", "normal! 1G4l"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['\tx', 'b', 'c'])", CBOTH, "wincmd w", "normal! 1G3l"],
    # tab pages: the windows of another one do not follow
    TWO + [CBOTH, "tab split", "normal! 50G", "tabprevious"],
    # 'scrollbind' with :windo
    TWO + ["windo setlocal scb crb", "windo echo &l:scb &l:crb"],
    # the other ways of setting 'scrollbind'
    TWO + ["set scb", "normal! 40G", "wincmd w", "let &scb = 1", "wincmd w", "normal! l"],
    TWO + ["set scb", "normal! 40G", "wincmd w", "let &l:scb = 1", "normal! 3j"],
    TWO + ["set scb", "normal! 40G", "call setwinvar(1, '&scb', 1)", "normal! 5j"],
    TWO + ["set scb", "normal! 40G", "call win_execute(win_getid(1), 'set scb')", "normal! 5j"],
    # :windo checks after each window
    TWO + [BOTH, "windo call winrestview({'topline': 20})"],
    THREE + [BOTH, "windo call winrestview({'topline': 10 * winnr()})"],
    # the position after :edit, with 'scrollopt' jump
    TWO + ["set sbo=ver,jump", BOTH, "normal! 40G", "wincmd w", "e c.x", "normal! 10G", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver,jump", BOTH, "wincmd w", "e c.x", "normal! 20G", "set scb", "wincmd w", "normal! l"],
    TWO + ["set sbo=ver,jump", BOTH, "wincmd w", "enew", "set scb", "wincmd w", "normal! 30G", "wincmd w", "normal! l"],
    # a resize
    TWO + [BOTH, "normal! 40G", "set lines=15"],
    TWO + [BOTH, "normal! 40G", "wincmd w", "set lines=12", "normal! l"],
    # :view and :sview
    ["e a.x", "view b.x", "echo &ro bufname()"],
    ["e a.x", "view", "echo &ro bufname()"],
    ["e a.x", "split", "view", "echo &ro bufname()"],
    ["e a.x", "sview b.x", "echo &ro bufname() winnr('$')"],
    ["e a.x", "split b.x", "wincmd w", "view b.x", "echo &ro bufname()"],
    ["e a.x", "view b.x", "e c.x", "echo &ro", "b b.x", "echo &ro"],
    ["e a.x", "call setline(1, 'x')", "view b.x"],
    ["e a.x", "call setline(1, 'x')", "view! b.x", "echo &ro bufname()"],
    ["e a.x", "3sview b.x", "echo winheight(0) &ro"],
    ["vie a.x", "echo &ro", "sv b.x", "echo &ro winnr('$')"],
    ["e a.x", "view +5 b.x", "echo line('.') &ro"],
    # CTRL-W ^
    ["e a.x", "e b.x", "exe \"normal! \\<C-W>^\"", "echo winnr('$') bufname() bufname('#')"],
    ["exe \"normal! \\<C-W>^\""],
    ["e a.x", "exe \"normal! 99\\<C-W>^\""],
    ["e a.x", "e b.x", "e c.x", "exe \"normal! 1\\<C-W>^\"", "echo winnr('$') bufname()"],
    ["e a.x", "e b.x", "exe \"normal! \\<C-W>\\<C-^>\"", "echo winnr('$') bufname()"],
    ["e a.x", "e b.x", "exe \"normal! \\<C-W>^\"", "echo getjumplist()[1] len(getjumplist()[0])"],
    # winrestview / topline changes made by Ex commands do not sync, the next Normal command does
    TWO + [BOTH, "call winrestview({'topline': 30})", "echo getwininfo(win_getid(2))[0].topline", "normal! j"],
    # 'cursorbind' with 'virtualedit': the coladd and visual column follow
    TWO + [CBOTH, "windo set ve=all", "normal! 1G5l", "normal! l"],
    TWO + [CBOTH, "windo set ve=all", "normal! 1G5l", "echo getcurpos(win_getid(1))[1:5] getcurpos(win_getid(2))[1:5]"],
    TWO + [CBOTH, "windo set ve=all", "normal! 1G$", "normal! l", "echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:5]})"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['abc', 'abcdefghij', 'x'])", "windo set cursorbind ve=all", "wincmd w", "call setpos('.', [0,1,4,2])", "normal! l", "echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:4]})"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['a\tb', 'a日b', 'x'])", "windo set cursorbind ve=all", "wincmd w", "call setpos('.', [0,1,2,1])", "normal! l", "echo map(range(1, winnr('$')), {_, w -> [getcurpos(win_getid(w))[1:4], winsaveview(win_getid(w)).coladd]})"],
    ["set nowrap lines=20 columns=60", "e a.x", "vsplit", "enew", "call setline(1, ['abc', 'a日b', 'x'])", "windo set cursorbind ve=all", "wincmd w", "call setpos('.', [0,1,4,2])", "normal! l", "echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:4]})"],
    TWO + [CBOTH, "windo set ve=all", "normal! 1G5l", "wincmd w", "normal! 1G5l", "normal! l"],
    TWO + [CBOTH, "windo set ve=onemore", "normal! 1G$", "normal! l"],
]

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
LAYOUTS = [TWO, THREE, ["set nowrap lines=20 columns=60", "e a.x", "vsplit d.x"], ["set lines=20 columns=60", "e a.x", "vsplit c.x"]]
SETUP = ["set scb", "wincmd w", "set crb", BOTH, CBOTH, "set sbo=ver,hor", "set sbo=ver", "set sbo=hor,jump", "set so=0", "set so=3"]
KEYS = ["10\\<C-E>", "5\\<C-Y>", "\\<C-F>", "\\<C-B>", "\\<C-D>", "\\<C-U>", "G", "gg", "{n}G", "zt", "zz", "zb", "{n}j", "{n}k",
        "10zl", "zh", "$", "0", "w", "e", "H", "L", "M", "\\<C-W>w", "\\<C-W>p"]
random_cases = []
for _ in range(int(sys.argv[2]) if len(sys.argv) > 2 else 200):
    lines = list(rng.choice(LAYOUTS))
    lines += rng.sample(SETUP, rng.randint(1, 4))
    for _ in range(rng.randint(1, 4)):
        what = rng.random()
        if what < 0.1:
            lines.append("syncbind")
        elif what < 0.2:
            lines.append("wincmd w")
        else:
            lines.append('exe "normal! ' + rng.choice(KEYS).format(n=rng.randint(1, 90)) + '"')
    random_cases.append(lines)

out = []
for lines in FIXED + random_cases:
    out.append("\n".join([FILES, *lines, STATE]))
print('\n"---\n'.join(out))
