#!/usr/bin/env python3
"""Writes the corpus of `g@` and 'operatorfunc' (`op_function` of ops.c): the type argument, `'[`/`']`, counts, `.`, Visual mode,
Funcref, lambda and script-local values, `E774`, errors in the function, 'virtualedit', 'selection', `v:operator`, `mode()`.

    python3 -I tools/opfunc_cases.py > crates/rim/src/editor/script/cases/opfunc.vim

Record it with `tools/vimscript_oracle.py`.
"""
import itertools

FUNC = [
    'function! Op(type) abort',
    '  echo a:type getpos("\'[") getpos("\']") getcurpos() mode(1) v:operator',
    'endfunction',
]
TEXT = 'call setline(1, ["one two three", "  four five", "", "six\\tseven eight", "nine ten", "äöü ëï end"])'
SETS = ['set opfunc=Op', 'set ve=all opfunc=Op', 'set sel=exclusive opfunc=Op', 'set ve=onemore sel=old opfunc=Op']
KEYS = ['g@w', 'g@e', 'g@iw', 'g@j', 'g@g@', '2g@g@', 'g@2w', '3g@l', 'g@$', 'g@vj', 'g@Vw', 'g@\\<C-V>je', 'g@}',
        'vjg@', 'Vjg@', '\\<C-V>jlg@', '\\<C-V>j$g@', 'veg@', 'g@0', 'g@ap', 'g@@', 'g@\\<Esc>', 'g@iwj.', 'g@j.']
POS = ['1G4|', '2G3|', '4G6|', '6G3|']

cases = []
for sets, keys, pos in itertools.product(SETS, KEYS, POS):
    cases.append('\n'.join(FUNC + [TEXT, sets, f'execute "normal! {pos}{keys}"', 'echo getcurpos() v:operator']))
SPECIAL = [
    # Empty: E774.
    [TEXT, 'execute "normal! g@w"', 'echo v:operator', 'set opfunc=', 'execute "normal! g@w"'],
    # Funcref, lambda, script-local, partial; the value reads back.
    FUNC + [TEXT, 'let &opfunc = function("Op")', 'set opfunc?', 'normal! g@w'],
    [TEXT, 'let &opfunc = {t -> execute("echo \\"lambda\\" t", "")}', 'echo &opfunc', 'normal! g@j'],
    [TEXT, 'set opfunc={t\\ ->\\ execute("echo\\ t",\\ "")}', 'echo &opfunc', 'normal! g@w'],
    [TEXT, 'function! s:Loc(t)', '  echo "loc" a:t', 'endfunction', 'set opfunc=s:Loc', 'echo &opfunc =~ "Loc"', 'normal! g@w',
     'let &opfunc = function("s:Loc")', 'normal! g@j'],
    [TEXT, 'function! P(x, t)', '  echo a:x a:t', 'endfunction', 'let &opfunc = function("P", ["part"])', 'echo &opfunc', 'normal! Vg@'],
    [TEXT, 'set opfunc=NoSuch', 'normal! g@w', 'echo "after"'],
    [TEXT, 'set opfunc=123', 'echo &opfunc'],
    [TEXT, 'let &opfunc = 0', 'echo &opfunc'],
    [TEXT, 'let &opfunc = []', 'echo &opfunc'],
    # Errors inside.
    [TEXT, 'function! E(t) abort', '  echo "in"', '  call nosuch()', '  echo "not"', 'endfunction', 'set opfunc=E', 'normal! g@w',
     'echo "next"'],
    [TEXT, 'function! T(t)', '  throw "oops"', 'endfunction', 'set opfunc=T', 'try', '  normal! g@w', 'catch', '  echo v:exception', 'endtry'],
    # A changing function, dot repeat, count with dot, undo.
    [TEXT, 'function! Up(t)', '  if a:t == "line"', '    \'[,\']s/^/> /', '  else', '    normal! `[v`]U', '  endif', 'endfunction',
     'set opfunc=Up', 'normal! g@w', 'echo getline(1) getcurpos()', 'normal! w.', 'echo getline(1)', 'normal! j2.', 'echo getline(1, 3)',
     'normal! u', 'echo getline(1, 3)', 'normal! 5Gg@g@', 'echo getline(5, 6)', 'normal! j.', 'echo getline(5, 6)'],
    # The function changes the redo with its own commands: `.` is still `g@`.
    [TEXT, 'function! X(t)', '  normal! x', '  echo a:t', 'endfunction', 'set opfunc=X', 'normal! g@l', 'echo getline(1)', 'normal! .',
     'echo getline(1)'],
    # 'virtualedit' changed inside; v:operator after other operators.
    [TEXT, 'function! V(t)', '  set ve=all', '  echo a:t &ve', 'endfunction', 'set opfunc=V', 'normal! g@w', 'echo &ve',
     'normal! dw', 'echo v:operator', 'normal! yy', 'echo v:operator', 'normal! x', 'echo v:operator', 'normal! guw', 'echo v:operator',
     'normal! vg@', 'echo v:operator'],
    # `:normal` without `!` and a mapping with g@.
    FUNC + [TEXT, 'set opfunc=Op', 'nnoremap <expr> Q "\\<Cmd>set opfunc=Op\\<CR>g@"', 'normal Qw', 'normal QQ', 'normal 2Qj'],
]
for c in SPECIAL:
    cases.append('\n'.join(c))
print('\n"---\n'.join(cases))
