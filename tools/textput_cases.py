#!/usr/bin/env python3
"""Writes the corpus of the `TextPutPre` and `TextPutPost` events (`put_do_autocmd` of register.c): every put that goes through
`do_put` (`p`, `P`, `gp`, `gP`, `]p`, Visual put, block put, `:put`, the `.` register, the special registers, Insert `Ctrl-R
Ctrl-O`), the keys of `v:event`, `setreg()` in `TextPutPre`, the text lock, the recursion and `:lockmarks`.

    python3 -I tools/textput_cases.py > crates/rim/src/editor/script/cases/textput.vim

Record it with `tools/vimscript_oracle.py`.
"""

TEXT = 'call setline(1, ["one two", "  three four", "five six"])'
HANDLER = [
    'function! H(ev)',
    '  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents',
    '  echo a:ev getline(1, "$") getcurpos()',
    'endfunction',
    'autocmd TextPutPre * call H("pre")',
    'autocmd TextPutPost * call H("post")',
]
SETUP = [
    TEXT,
    'call setreg("a", "chr")',
    'call setreg("b", ["l1", "l2"])',
    'call setreg("c", ["b1", "bb2"], "b")',
    'call setreg(\'"\', "unn")',
    'normal! 2G4|',
]
ECHO = [
    'echo getline(1, "$")',
    'echo getpos("\'[") getpos("\']") getcurpos()',
]
PUTS = [
    'normal! p', 'normal! P', 'normal! gp', 'normal! gP', 'normal! 2p', 'normal! 3P',
    'normal! "ap', 'normal! "aP', 'normal! "bp', 'normal! "bP', 'normal! 2"bgp', 'normal! "cp', 'normal! "cP', 'normal! 2"cp',
    'normal! "bgP', 'normal! "cgp',
    'normal! ]p', 'normal! [p', 'normal! "b]p', 'normal! "b[p', 'normal! "b]P', 'normal! "a]p',
    'normal! "_p', 'normal! "zp', 'normal! "%p', 'normal! "#p', 'normal! "/p', 'normal! ":p',
    'normal! "0p', 'normal! "1p', 'normal! "-p',
    'normal! viwp', 'normal! viwP', 'normal! Vp', 'normal! VP', 'normal! "bVp', 'normal! "bviwp', 'normal! "cviwp',
    'execute "normal! \\<C-V>jlp"', 'execute "normal! \\<C-V>jl\\"bp"', 'execute "normal! \\<C-V>jl\\"cP"',
    'put', 'put!', 'put a', 'put b', '1put c', '0put a', 'put _', 'put z', '$put =\'xx\'', 'put =[\'e1\', \'e2\']',
    'put %', 'put :',
    'execute "normal! \\"=\'ex\'\\<CR>p"', 'execute "normal! \\"=\'e1\\ne2\'\\<CR>p"', 'execute "normal! \\"=\'e1\\n\'\\<CR>P"',
    'execute "normal! \\"=[\'l1\', \'l2\']\\<CR>p"',
    'execute "normal! a\\<C-R>\\<C-O>a\\<Esc>"', 'execute "normal! a\\<C-R>\\<C-P>b\\<Esc>"',
    'execute "normal! a\\<C-R>\\<C-O>c\\<Esc>"', 'execute "normal! a\\<C-R>a\\<Esc>"', 'execute "normal! a\\<C-R>b\\<Esc>"',
    'execute "normal! a\\<C-R>\\<C-R>b\\<Esc>"',
]
DOT = [
    'execute "normal! ixy\\<Esc>"',
    'execute "normal! ixy\\<CR>z\\<Esc>"',
]
DOTPUTS = ['normal! ".p', 'normal! ".P', 'normal! 2".p', 'put .', 'put! .', 'normal! viw".p', 'normal! V".p']

cases = []
for p in PUTS:
    cases.append('\n'.join(SETUP + HANDLER + [p] + ECHO))
for d in DOT:
    for p in DOTPUTS:
        cases.append('\n'.join(SETUP + [d, 'normal! 1G'] + HANDLER + [p] + ECHO))
SPECIAL = [
    # Only one of the two events.
    SETUP + ['autocmd TextPutPre * echo "pre" v:event.regcontents getline(1, "$")', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPost * echo "post" v:event.regcontents getline(1, "$")', 'normal! "bp'] + ECHO,
    SETUP + ['autocmd TextPutPre * echo "pre"', 'normal! ixy\x1b', 'normal! ".p'] + ECHO,
    # `setreg()` in TextPutPre changes what is put, not what the special registers give.
    SETUP + ['autocmd TextPutPre * call setreg(v:event.regname, "new")', 'autocmd TextPutPost * echo v:event.regcontents',
             'normal! "ap'] + ECHO,
    SETUP + ['autocmd TextPutPre * call setreg(\'"\', ["n1", "n2"])', 'autocmd TextPutPost * echo v:event.regcontents v:event.regtype',
             'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * call setreg(\'"\', "new")', 'autocmd TextPutPost * echo v:event.regcontents', 'normal! viwp'] + ECHO,
    SETUP + ['autocmd TextPutPre * call setreg("b", "new")', 'put b'] + ECHO,
    SETUP + ['autocmd TextPutPre * call setreg(":", "new")', 'normal! ":p'] + ECHO,
    # The text lock, `v:event` locked, errors in the handler.
    SETUP + ['autocmd TextPutPre * call setline(1, "x")', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPost * call setline(1, "x")', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * normal! x', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPost * normal! p', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * let v:event.regname = "q"', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * call add(v:event.regcontents, "q")', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * let v:event.new = 1', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * throw "oops"', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * throw "oops"', 'try', '  normal! p', 'catch', '  echo "caught" v:exception', 'endtry'] + ECHO,
    SETUP + ['autocmd TextPutPost * echoerr "bad"', 'put a'] + ECHO,
    SETUP + ['autocmd TextPutPre * call nosuch()', 'normal! p'] + ECHO,
    # A put in a handler does not trigger the events again; `v:event` is empty after.
    SETUP + ['autocmd TextPutPre * echo "pre" v:event.regname | put b', 'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre * echo "pre" v:event.regname', 'autocmd TextPutPost * echo "post" v:event.regname',
             'autocmd TextYankPost * echo "yank" v:event.regname | normal! "bp', 'normal! yy'] + ECHO,
    SETUP + ['autocmd TextPutPost * let g:ev = copy(v:event)', 'normal! p', 'echo v:event g:ev.regname g:ev.visual'] + ECHO,
    # `:lockmarks`.
    SETUP + ['autocmd TextPutPre,TextPutPost * echo "put" getpos("\'[") getpos("\']")', 'lockmarks normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPre,TextPutPost * echo "put" getpos("\'[") getpos("\']")', 'lockmarks put b'] + ECHO,
    SETUP + ['autocmd TextPutPre,TextPutPost * echo "put" getpos("\'[") getpos("\']")', 'normal! "bp'] + ECHO,
    # Patterns, buffer-local autocommands, `<abuf>`, `:noautocmd`, 'eventignore'.
    SETUP + ['autocmd TextPutPost *.txt echo "txt"', 'autocmd TextPutPost <buffer> echo "buf" expand("<abuf>") expand("<afile>")',
             'normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPost * echo "post"', 'noautocmd normal! p'] + ECHO,
    SETUP + ['autocmd TextPutPost * echo "post"', 'set eventignore=TextPutPre', 'normal! p', 'set eventignore=TextPutPost', 'normal! p',
             'set eventignore='] + ECHO,
    # Undo after a put whose handler set a register.
    SETUP + ['autocmd TextPutPre * call setreg("x", "y")', 'normal! p', 'undo'] + ECHO + ['echo @x'],
    # Read-only buffer.
    SETUP + HANDLER + ['setlocal nomodifiable', 'normal! p', 'put a'] + ECHO,
]
for c in SPECIAL:
    cases.append('\n'.join(c))
print('\n"---\n'.join(cases))
