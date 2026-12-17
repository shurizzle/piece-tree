#!/usr/bin/env python3
"""Writes the corpus `autowrite`: 'autowrite', 'autowriteall', 'write', 'writeany', 'confirm' and `:confirm`, the commands that leave a
changed buffer (`check_changed`, `can_abandon`, `autowrite_all`), the checks of `:write` (`not_writing`, `check_readonly`,
`check_overwrite`). Without a UI the dialogs of Neovim answer their default button (`do_dialog`).

Usage: python3 -I tools/autowrite_cases.py > crates/rim/src/editor/script/cases/autowrite.vim, then record it with
`tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""

# 'hidden' is off: Neovim has it on, and a hidden buffer is never written or asked about.
FILES = 'set nohidden | for f in ["a.x", "b.x", "c.x"] | call writefile([f . " one", f . " two", f . " three"], f) | endfor'
# What a case ends with: the current buffer, each buffer (name, changed, loaded, hidden), the first line of each file, the windows.
STATE = ("echo bufname() map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})"
         " map(['a.x', 'b.x', 'c.x', 'Untitled'], {_, f -> filereadable(f) ? readfile(f)[0] : '-'}) winnr('$') tabpagenr('$')")

CH = "call setline(1, 'changed')"
A = ["e a.x", CH]

CASES = [
    # the options
    ["echo &aw &awa &write &cf &wa", "set aw awa nowrite cf wa", "echo &aw &awa &write &cf &wa", "set all&", "echo &aw &awa &write &cf &wa"],
    ["setlocal aw", "echo &aw"],
    # :edit
    A + ["e b.x"],
    ["set aw"] + A + ["e b.x"],
    ["set awa"] + A + ["e b.x"],
    ["set aw nowrite"] + A + ["e b.x"],
    ["set aw"] + A + ["setlocal ro", "e b.x"],
    ["set aw"] + A + ["setlocal bt=nowrite", "e b.x"],
    ["set aw", "enew", CH, "e b.x"],
    ["set aw"] + A + ["e! b.x"],
    ["set aw"] + A + ["split", "e b.x"],
    ["set aw"] + A + ["e"],
    ["set awa"] + A + ["e"],
    ["set awa"] + A + ["e!"],
    ["set aw"] + A + ["enew"],
    ["set awa"] + A + ["enew"],
    ["set aw hidden"] + A + ["e b.x"],
    # the argument list
    ["set aw", "args a.x b.x c.x", CH, "next"],
    ["set aw", "args a.x b.x c.x", CH, "next!"],
    ["set awa", "args a.x b.x c.x", CH, "last"],
    ["args a.x b.x c.x", CH, "next"],
    ["set aw", "args a.x b.x c.x", CH, "argument 3"],
    ["set aw", "args a.x b.x c.x", "last", CH, "rewind"],
    ["set aw", "args a.x b.x c.x", CH, "snext"],
    ["set aw", "args a.x b.x c.x", CH, "next b.x c.x"],
    ["set aw", "args a.x b.x c.x", "argdo call setline(1, 'all')"],
    ["args a.x b.x c.x", "argdo call setline(1, 'all')"],
    ["set aw", "args a.x b.x c.x", "split", "split", CH, "wincmd w", CH, "all"],
    # :wnext, :wNext, :wprevious
    ["args a.x b.x c.x", CH, "wnext"],
    ["args a.x b.x c.x", CH, "2wnext"],
    ["args a.x b.x c.x", "last", CH, "wNext"],
    ["args a.x b.x c.x", "last", CH, "wprevious"],
    ["args a.x b.x c.x", CH, "wnext d.x", "echo readfile('d.x')"],
    ["args a.x b.x c.x", CH, "wnext b.x"],
    ["args a.x b.x c.x", CH, "wnext! b.x"],
    ["args a.x b.x c.x", CH, "setlocal ro", "wnext"],
    ["args a.x b.x c.x", CH, "setlocal ro", "confirm wnext"],
    ["set nowrite", "args a.x b.x c.x", CH, "wnext"],
    ["args a.x b.x c.x", "last", CH, "wnext"],
    ["args a.x b.x c.x", "wn", "wN", "wp", "echo argidx()"],
    # :drop
    ["drop b.x"],
    A + ["drop b.x"],
    ["set aw"] + A + ["drop b.x"],
    A + ["split b.x", "wincmd w", "drop b.x c.x", "echo argv() winnr()"],
    A + ["drop! b.x"],
    ["drop b.x c.x", "echo argv() argidx()"],
    ["drop +2 b.x", "echo line('.')"],
    ["e a.x", "tab drop b.x c.x", "echo argv()"],
    ["tab drop b.x"],
    ["e b.x", "tabnew a.x", "tab drop b.x c.x", "echo tabpagenr()"],
    ["set hidden"] + A + ["drop b.x"],
    ["drop"],
    # buffers
    ["set aw", "e b.x"] + A + ["b b.x"],
    ["set aw", "e b.x"] + A + ["bnext"],
    ["set aw", "e b.x"] + A + ["sbuffer b.x"],
    ["set aw", "e b.x"] + A + ["exe \"normal! \\<C-^>\""],
    ["e b.x"] + A + ["exe \"normal! \\<C-^>\""],
    ["set aw", "e b.x"] + A + ["bdelete"],
    ["set awa", "e b.x", CH, "e a.x", "bdelete b.x"],
    ["set aw", "e b.x"] + A + ["setlocal ro", "b b.x"],
    ["set aw", "e b.x"] + A + ["b! b.x"],
    # gf and tags
    ["set aw", "e a.x", "call setline(1, 'b.x')", "normal! gf"],
    ["e a.x", "call setline(1, 'b.x')", "normal! gf"],
    ["set aw", "call writefile(['foo\tb.x\t2'], 'tags')"] + A + ["tag foo"],
    ["call writefile(['foo\tb.x\t2'], 'tags')"] + A + ["tag foo"],
    # windows
    ["set aw"] + A + ["split b.x", CH, "wincmd w", "only"],
    ["set awa"] + A + ["split b.x", "only"],
    A + ["split b.x", "only"],
    ["set aw"] + A + ["split b.x", "wincmd w", "close"],
    ["set awa"] + A + ["split b.x", "wincmd w", "quit"],
    ["set aw"] + A + ["split b.x", "wincmd w", "quit"],
    A + ["split b.x", "wincmd w", "quit"],
    ["set awa"] + A + ["setlocal ro", "split b.x", "wincmd w", "quit"],
    # quitting is refused: the output stays
    ["set awa"] + A + ["setlocal ro", "qall"],
    ["set aw"] + A + ["qall"],
    A + ["e! b.x", CH, "e! c.x", "qall"],
    ["set awa", "e b.x", CH, "setlocal ro", "e! a.x", "split c.x", CH, "setlocal ro", "qall"],
    # the shell (`:!` is in the tests of `editor/tests.rs`: its output goes to the terminal of a headless Neovim)
    ["set aw makeprg=true makeef=mk.err"] + A + ["silent make"],
    ["set awa makeprg=true makeef=mk.err"] + A + ["setlocal ro", "silent make"],
    ["set aw makeprg=true makeef=mk.err", "e b.x", CH, "e! a.x", CH, "silent make"],
    # 'write'
    ["set nowrite"] + A + ["w"],
    ["set nowrite"] + A + ["w d.x"],
    ["set nowrite"] + A + ["wall"],
    ["set nowrite"] + A + ["update"],
    ["set nowrite"] + A + ["wq"],
    ["set nowrite cf"] + A + ["e b.x"],
    # 'writeany'
    A + ["w b.x"],
    ["set wa"] + A + ["w b.x"],
    A + ["1,2w"],
    ["set wa"] + A + ["1,2w"],
    ["set wa"] + A + ["file b.x", "w"],
    A + ["file b.x", "w"],
    # the file may not be written
    A + ["call setfperm('a.x', 'r--r--r--')", "w"],
    A + ["call setfperm('a.x', 'r--r--r--')", "w!"],
    A + ["setlocal ro", "w"],
    A + ["setlocal ro", "wall"],
    # 'confirm' and :confirm: no UI, the default button
    ["set cf"] + A + ["e b.x"],
    A + ["confirm e b.x"],
    A + ["confirm e"],
    ["set cf", "enew", CH, "e b.x"],
    ["set cf"] + A + ["setlocal ro", "e b.x"],
    ["set cf"] + A + ["b b.x"],
    ["set cf", "e b.x"] + A + ["exe \"normal! \\<C-^>\""],
    ["set cf", "e b.x"] + A + ["bdelete"],
    A + ["e! b.x", "confirm bdelete a.x"],
    A + ["split b.x", "wincmd w", "confirm close"],
    A + ["split b.x", "wincmd w", "confirm quit"],
    A + ["split b.x", CH, "confirm only"],
    ["set cf", "args a.x b.x c.x", CH, "next"],
    ["args a.x b.x c.x", "confirm qall"],
    A + ["confirm w b.x"],
    A + ["confirm 1,2w"],
    A + ["setlocal ro", "confirm w"],
    A + ["call setfperm('a.x', 'r--r--r--')", "confirm w"],
    A + ["file b.x", "confirm w"],
    A + ["setlocal ro", "confirm wall"],
    A + ["tabnew b.x", CH, "tabprevious", "confirm tabclose 2"],
    A + ["tabnew b.x", CH, "tabprevious", "tabclose 2"],
    ["set cf"] + A + ["argdo echo 1"],
    ["set cf", "call writefile(['foo\tb.x\t2'], 'tags')"] + A + ["tag foo"],
    A + ["confirm tag foo"],
    ["set cf", "e a.x", "call setline(1, 'b.x')", "normal! gf"],
]

out = []
for lines in CASES:
    out.append("\n".join([FILES, *lines, STATE]))
print('\n"---\n'.join(out))
