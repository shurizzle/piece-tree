#!/usr/bin/env python3
"""Writes the corpora of the quickfix and location lists (`quickfix.c`).

`list` (default, corpus `qf`): 'errorformat' and how lines are read (`:cexpr`, `:cgetexpr`, `:caddexpr`, `:cbuffer`, `:cfile`, the
`l` forms), `:clist`, the jumps (`:cc`, `:cnext`, `:cnfile`, `:cabove`...), the stack (`:colder`, `:cnewer`, `:chistory`, 'chistory'),
`getqflist()`, `setqflist()`, `getloclist()`, `setloclist()`, the marks that follow edits, `QuickFixCmdPre`/`QuickFixCmdPost`, `:cdo`
and its family, `:make`, `:grep`, `:vimgrep`, `:ltag`.
`win` (corpus `qfwin`): the quickfix and location list windows (`:copen`, `:cwindow`, `:cclose`, `:cbottom`, `:lopen`...), the text
of their buffer and 'quickfixtextfunc', `<CR>` in them, the window a jump goes to.

Usage: python3 -I tools/qf_cases.py [list|win] [seed] [count] > crates/rim/src/editor/script/cases/qf.vim (or `qfwin.vim`), then
record it with `tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""
import random
import sys

A_C = ["int a1;", "int a2 = foo;", "  int a3;", "int a4 = foo;", "int a5;", "\tint a6;", "int a7 = foo;", "int a8;", "int a9 = bar;",
       "int a10;"]
B_C = ["int b1 = foo;", "int b2;", "int b3 = bar;", "int b4 = foo;", "int b5;", "int b6;"]
C_C = ["int c1;", "int c2 = foo;", "int c3;"]
ERRS = ["a.c:2:5: error: first", "a.c:4: warning: second", "noise line", "b.c:3:1: third", "sub/c.c:2: fourth"]
MULTI = ["Error 12 in a.c line 3", "  more text", "  end", "W: b.c line 2", "x"]


def vlist(lines):
    return "[" + ", ".join("'" + l.replace("'", "''") + "'" for l in lines) + "]"


FILES = (f"call mkdir('sub', 'p') | call writefile({vlist(A_C)}, 'a.c') | call writefile({vlist(B_C)}, 'b.c')"
         f" | call writefile({vlist(C_C)}, 'sub/c.c') | call writefile({vlist(ERRS)}, 'errs.txt')"
         f" | call writefile({vlist(MULTI)}, 'multi.txt')")
SORT = ("func S(v)\n  if type(a:v) == v:t_dict\n    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})\n  endif\n"
        "  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v\nendfunc\n"
        "func E(l)\n  return map(copy(a:l), {_, e -> [bufname(e.bufnr), e.lnum, e.end_lnum, e.col, e.end_col, e.vcol, e.nr,"
        " e.type, e.text, e.valid, e.pattern, e.module] + (has_key(e, 'user_data') ? [e.user_data] : [])})\nendfunc\n"
        "func AU()\n  for ev in ['BufNew', 'BufAdd', 'BufNewFile', 'BufReadPre', 'BufReadPost', 'BufEnter', 'BufLeave', 'BufWinEnter',"
        " 'BufWinLeave', 'BufUnload', 'BufDelete', 'BufWipeout', 'BufHidden', 'FileType']\n"
        "    exe 'au' ev '* echo \"' .. ev .. '\" expand(\"<afile>\") win_gettype() winnr(\"$\")'\n  endfor\nendfunc")
STATE = ("echo bufname() line('.') col('.') winnr('$') &modified"
         " | echo S(getqflist({'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0, 'context': 0}))"
         " | echo E(getqflist())"
         " | echo S(getloclist(0, {'nr': 0, 'idx': 0, 'size': 0, 'title': 0, 'id': 0, 'changedtick': 0}))"
         " | echo E(getloclist(0))")

ERRS_EXPR = vlist(ERRS)
FIXED = [
    # 'errorformat' default
    [f"cexpr {ERRS_EXPR}"],
    [f"cgetexpr {ERRS_EXPR}"],
    [f"cexpr {ERRS_EXPR}", f"caddexpr ['b.c:5: added']"],
    [f"cgetexpr {ERRS_EXPR}", "caddexpr 'a.c:9: one string'"],
    ["cexpr 'a.c:3: x\nb.c:4: y\n'"],
    ["cexpr []"],
    ["cexpr 42"],
    ["cexpr ['nothing here', 'none']"],
    ["cexpr ['\"a.c\", line 4: in quotes', 'a.c(5): paren', 'a.c|6| bar', 'a.c|7 col 3| bar col', 'a.c:8:2:no space']"],
    ["cexpr ['make: *** [a.c:2: x] Error 1', 'In file included from a.c:3:4:', 'a.c:5:1: real']"],
    ["cexpr ['make[1]: Entering directory ''sub''', 'c.c:2: in sub', 'make[1]: Leaving directory ''sub''', 'a.c:1: back']"],
    ["cexpr ['make: Entering directory ''sub''', 'c.c:3: in sub', 'a.c:2: not in sub']"],
    ["cexpr ['Making all in sub', 'c.c:1: made']"],
    # custom 'errorformat'
    ["set efm=%f:%l:%c:%m", "cexpr ['a.c:3:4:msg', 'a.c:3:msg', 'b.c:2:1:x']"],
    ["set efm=%E%f:%l:%m,%C%m,%Z%m", "cexpr ['a.c:3:start', 'middle', 'end', 'b.c:2:other']"],
    ["set efm=%EError\\ %n\\ in\\ %f\\ line\\ %l,%C\\ \\ %m,%Z\\ \\ end", "cgetfile multi.txt"],
    ["set efm=%A%f:%l:%m,%C%p^,%-C%.%#", "cexpr ['a.c:4:pointer', '\t  ^', 'b.c:2:other']"],
    ["set efm=%f:%l:%v:%m", "cexpr ['a.c:6:9:virtual']", "cc"],
    ["set efm=%f:%l:%t:%m", "cexpr ['a.c:1:w:warn', 'a.c:2:e:err', 'a.c:3:i:info', 'a.c:4:n:note', 'a.c:5:x:other']", "clist"],
    ["set efm=%f:%n:%l:%m", "cexpr ['a.c:42:3:numbered']", "clist", "cc"],
    ["set efm=%f:%s", "cexpr ['a.c:int a5;', 'b.c:int b2;']", "cc", "clist"],
    ["set efm=%o:%f:%l:%m", "cexpr ['mod:a.c:2:with module']", "clist", "cc"],
    ["set efm=%b:%l:%m", "edit b.c", "cexpr [bufnr('b.c') . ':3:by number', '99:1:bad']", "clist!"],
    ["set efm=%f:%l-%e:%c-%k:%m", "cexpr ['a.c:2-4:3-7:range']", "clist", "cc"],
    ["set efm=%-Gskip%.%#,%f:%l:%m", "cexpr ['skip this', 'a.c:3:kept']", "clist!"],
    ["set efm=%+Gkeep%.%#,%f:%l:%m", "cexpr ['keep this', 'a.c:3:kept']", "clist!"],
    ["set efm=%f:%l:%m,%-G%.%#", "cexpr ['a.c:1:x', 'junk', 'b.c:2:y']", "clist!"],
    ["set efm=%P[%f],%Q,%l:%m,%-G%.%#", "cexpr ['[a.c]', '3:in a', '4:in a too', '', '[b.c]', '2:in b']", "clist"],
    ["set efm=%OSkip\\ %f,%f:%l:%m", "cexpr ['Skip a.c', 'b.c:2:x']", "clist!"],
    ["set efm=%DEnter\\ %f,%XLeave\\ %f,%f:%l:%m", "cexpr ['Enter sub', 'c.c:2:x', 'Leave sub', 'a.c:3:y']", "clist"],
    ["set efm=%DEnter\\ %f,%f:%l:%m", "cexpr ['Enter', 'a.c:3:y']"],
    ["set efm=%f:%l:%m,%>%f:%l:%m", "cexpr ['a.c:3:y']"],
    ["set efm=%f:%*\\\\d:%l:%m", "cexpr ['a.c:999:2:skip digits']", "clist"],
    ["set efm=%f:%*[a-z]:%l:%m", "cexpr ['a.c:abc:2:skip letters']", "clist"],
    ["set efm=%%%f:%l:%m", "cexpr ['%a.c:2:percent']", "clist"],
    ["set efm=%f\\ %l\\ %m", "cexpr ['a.c 4 spaced']", "clist"],
    ["set efm=%f:%l:%m%%", "cexpr ['a.c:4:pct%']", "clist"],
    ["set efm=%f:%l:%m", "cexpr ['A.C:3:case']", "clist!"],
    ["set efm=%f%l", "cexpr ['a.c5']"],
    ["set efm=%f:%f:%l", "cexpr ['a.c:b.c:2']"],
    ["set efm=%Dx%l", "cexpr ['x2']"],
    ["set efm=%f:%*[a-z", "cexpr ['x']"],
    ["set efm=%f:%*x", "cexpr ['x']"],
    ["set efm=%Y%f", "cexpr ['x']"],
    ["set efm=%f:%l:%q", "cexpr ['x']"],
    ["set efm=", "cexpr ['a.c:1:x']"],
    ["setlocal efm=%f\\|%l\\|%m", "cexpr ['a.c|2|local']", "clist"],
    ["setlocal efm=%f\\|%l\\|%m", "cbuffer"],
    # :clist
    [f"cexpr {ERRS_EXPR}", "clist"],
    [f"cexpr {ERRS_EXPR}", "clist!"],
    [f"cexpr {ERRS_EXPR}", "clist 2,3"],
    [f"cexpr {ERRS_EXPR}", "clist -2"],
    [f"cexpr {ERRS_EXPR}", "clist! -2,-1"],
    [f"cexpr {ERRS_EXPR}", "clist 3"],
    [f"cexpr {ERRS_EXPR}", "cnext", "clist +1"],
    [f"cexpr {ERRS_EXPR}", "clist +"],
    [f"cexpr {ERRS_EXPR}", "clist x"],
    [f"cexpr {ERRS_EXPR}", "filter /second/ clist"],
    [f"cexpr {ERRS_EXPR}", "filter! /a\\.c/ clist"],
    ["clist"],
    ["llist"],
    ["cexpr ['a.c:3: multi\nline\n  text']", "clist", "cc"],
    ["cexpr ['  a.c:3:   leading blanks']", "clist", "cc"],
    # jumps
    [f"cexpr {ERRS_EXPR}", "cnext"],
    [f"cexpr {ERRS_EXPR}", "cnext", "cnext", "cnext"],
    [f"cexpr {ERRS_EXPR}", "cnext", "cnext", "cnext", "cnext"],
    [f"cexpr {ERRS_EXPR}", "3cnext"],
    [f"cexpr {ERRS_EXPR}", "9cnext"],
    [f"cexpr {ERRS_EXPR}", "cprevious"],
    [f"cexpr {ERRS_EXPR}", "clast", "cprevious", "cNext"],
    [f"cexpr {ERRS_EXPR}", "clast", "2cprevious"],
    [f"cexpr {ERRS_EXPR}", "cc 3"],
    [f"cexpr {ERRS_EXPR}", "3cc"],
    [f"cexpr {ERRS_EXPR}", "cc 9"],
    [f"cexpr {ERRS_EXPR}", "cc 0"],
    [f"cexpr {ERRS_EXPR}", "$cc"],
    [f"cexpr {ERRS_EXPR}", "clast"],
    [f"cexpr {ERRS_EXPR}", "clast", "cfirst"],
    [f"cexpr {ERRS_EXPR}", "clast", "crewind"],
    [f"cexpr {ERRS_EXPR}", "crewind 4"],
    [f"cexpr {ERRS_EXPR}", "clast 2"],
    [f"cexpr {ERRS_EXPR}", "cnfile"],
    [f"cexpr {ERRS_EXPR}", "cnfile", "cnfile", "cnfile"],
    [f"cexpr {ERRS_EXPR}", "2cnfile"],
    [f"cexpr {ERRS_EXPR}", "clast", "cpfile"],
    [f"cexpr {ERRS_EXPR}", "clast", "cNfile", "cNfile"],
    [f"cexpr {ERRS_EXPR}", "cpfile"],
    ["cnext"],
    ["cc"],
    ["cexpr ['none', 'valid']", "cc"],
    ["cexpr ['none', 'valid']", "cnext"],
    ["cgetexpr ['none', 'valid']", "cnext", "cnext"],
    ["cexpr ['a.c:3: x', 'nofile.c:2: y']", "cnext"],
    ["cexpr ['a.c:30: past the end']"],
    ["cexpr ['a.c:0: line zero']"],
    ["set efm=%f:%l:%c:%m", "cexpr ['a.c:6:30:col past']"],
    ["set efm=%f:%l:%c:%m", "cexpr ['a.c:6:2:tab col']"],
    ["set efm=%f:%l:%v:%m", "cexpr ['a.c:6:3:tab vcol']"],
    ["edit b.c", "call setline(1, 'changed')", "cexpr ['a.c:3: x']"],
    ["edit b.c", "call setline(1, 'changed')", "cexpr! ['a.c:3: x']"],
    ["edit b.c", "call setline(1, 'changed')", "set hidden", "cexpr ['a.c:3: x']"],
    ["edit b.c", "call setline(1, 'changed')", "cgetexpr ['a.c:3: x']", "cc"],
    ["edit b.c", "call setline(1, 'changed')", "cgetexpr ['a.c:3: x']", "cc!"],
    ["cexpr ['a.c:3: x', 'a.c:5: y']", "set shortmess-=O", "cnext"],
    # :cabove and the like
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "5", "cbelow"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "5", "cabove"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "1", "2cbelow"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "9", "3cabove"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "9", "cbelow"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "1", "cabove"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "4", "cbelow"],
    ["cgetexpr ['a.c:2: x', 'a.c:4: y', 'a.c:4: y2', 'a.c:7: z', 'b.c:1: w']", "edit a.c", "4", "cabove"],
    ["set efm=%f:%l:%c:%m", "cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']", "edit a.c", "4", "normal! 5|", "cafter"],
    ["set efm=%f:%l:%c:%m", "cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']", "edit a.c", "4", "normal! 5|", "cbefore"],
    ["set efm=%f:%l:%c:%m", "cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']", "edit a.c", "4", "normal! 5|", "2cafter"],
    ["set efm=%f:%l:%c:%m", "cgetexpr ['a.c:4:2: x', 'a.c:4:6: y', 'a.c:4:9: z']", "edit a.c", "4", "normal! 9|", "cafter"],
    ["cgetexpr ['b.c:1: w']", "edit a.c", "cbelow"],
    ["cgetexpr ['a.c:2: x']", "edit a.c", "0cbelow"],
    ["cbelow"],
    ["lbelow"],
    ["cgetexpr ['none']", "edit a.c", "cbelow"],
    # the stack
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "cexpr ['a.c:3: three']", "colder"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "cexpr ['a.c:3: three']", "2colder", "cnewer"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "colder", "colder"],
    ["cexpr ['a.c:1: one']", "cnewer"],
    ["colder"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "cexpr ['a.c:3: three']", "chistory"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "cexpr ['a.c:3: three']", "2chistory", "chistory"],
    ["cexpr ['a.c:1: one']", "chistory 5"],
    ["chistory"],
    ["lhistory"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two']", "colder", "cexpr ['a.c:3: three']", "chistory"],
    ["for i in range(1, 12) | cexpr ['a.c:' . (i % 9 + 1) . ': list ' . i] | endfor", "chistory", "echo getqflist({'nr': '$'})"],
    ["set chistory=3", "for i in range(1, 5) | cgetexpr ['a.c:' . i . ': list ' . i] | endfor", "chistory"],
    ["for i in range(1, 5) | cgetexpr ['a.c:' . i . ': list ' . i] | endfor", "set chistory=2", "chistory", "echo &chistory"],
    ["set chistory=0"],
    ["set chistory=101"],
    ["setlocal lhistory=2", "for i in range(1, 4) | lgetexpr ['a.c:' . i . ': list ' . i] | endfor", "lhistory"],
    ["cexpr ['a.c:1: x', 'a.c:2: y']", "cexpr ['a.c:3: z']", "colder", "echo S(getqflist({'nr': 0, 'idx': 0}))", "cnext"],
    ["cexpr ['a.c:1: one']", "cexpr ['a.c:2: two with a title that is quite a bit longer than the rest']", "chistory"],
    # getqflist()
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'all': 1}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'items': 1, 'idx': 3}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'idx': 9, 'items': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'idx': 'x'}))"],
    [f"cgetexpr {ERRS_EXPR}", "cgetexpr ['a.c:1: x']", "echo S(getqflist({'nr': 1, 'size': 0, 'title': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "cgetexpr ['a.c:1: x']", "echo S(getqflist({'nr': '$', 'size': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'nr': 5, 'size': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'nr': 'x', 'size': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "let id = getqflist({'id': 0}).id", "cgetexpr ['a.c:1: x']", "echo S(getqflist({'id': id, 'size': 0, 'nr': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'id': 99, 'size': 0}))"],
    [f"cgetexpr {ERRS_EXPR}", "echo S(getqflist({'id': 'x', 'size': 0}))"],
    ["echo S(getqflist({'all': 1}))"],
    ["echo S(getloclist(0, {'all': 1}))"],
    ["echo S(getloclist(99, {'all': 1}))", "echo getloclist(99)"],
    ["echo getqflist(1)"],
    ["echo S(getqflist({'lines': ['a.c:2: one', 'x', 'b.c:3: two']}))"],
    ["echo S(getqflist({'lines': ['a.c|2| one'], 'efm': '%f|%l| %m'}))"],
    ["echo S(getqflist({'lines': 'a.c:2: x'}))"],
    ["echo S(getqflist({'lines': ['a.c:2: x'], 'efm': 1}))"],
    ["cgetexpr ['a.c:1: x']", "echo S(getqflist({'lines': ['b.c:2: y']}))", "echo E(getqflist())"],
    ["echo S(getqflist({'changedtick': 0}))", "cgetexpr ['a.c:1: x']", "caddexpr ['a.c:2: y']",
     "call setqflist([], 'a', {'title': 'T'})", "echo S(getqflist({'changedtick': 0}))"],
    # setqflist()
    ["call setqflist([{'filename': 'a.c', 'lnum': 3, 'col': 2, 'text': 'set'}, {'bufnr': 1, 'lnum': 5}])", "cc", "clist"],
    ["echo setqflist([{'filename': 'b.c', 'lnum': 2, 'end_lnum': 3, 'col': 1, 'end_col': 4, 'vcol': 1, 'nr': 7, 'type': 'W',"
     " 'text': 'all', 'module': 'mod', 'user_data': {'k': [1]}}])", "clist", "cc"],
    ["call setqflist([{'filename': 'a.c', 'pattern': 'a4', 'text': 'pat'}])", "cc", "clist"],
    ["call setqflist([{'filename': 'a.c', 'pattern': '^int a6', 'text': 'pat'}])", "cc"],
    ["call setqflist([{'filename': 'a.c', 'pattern': 'nothere', 'text': 'pat'}])", "cc"],
    ["call setqflist([{'text': 'no file'}, {'filename': 'a.c'}, {'filename': 'a.c', 'lnum': 2, 'valid': 0},"
     " {'text': 'forced', 'valid': 1}])", "clist!"],
    ["call setqflist([{'bufnr': 99, 'lnum': 1}, {'bufnr': 98, 'lnum': 2}])", "clist!"],
    ["call setqflist([1, 'x', {'filename': 'a.c', 'lnum': 1}])", "clist"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1, 'text': 'one'}])", "call setqflist([{'filename': 'a.c', 'lnum': 2, 'text': 'two'}], 'a')",
     "clist"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1, 'text': 'one'}])", "call setqflist([{'filename': 'a.c', 'lnum': 2, 'text': 'two'}], 'r')",
     "clist", "chistory"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}, {'filename': 'a.c', 'lnum': 5}, {'filename': 'a.c', 'lnum': 8}])", "cnext",
     "call setqflist([{'filename': 'a.c', 'lnum': 2}, {'filename': 'a.c', 'lnum': 6}, {'filename': 'a.c', 'lnum': 9}], 'u')",
     "echo getqflist({'idx': 0})"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1, 'col': 3}, {'filename': 'b.c', 'lnum': 5}])", "cnext",
     "call setqflist([{'filename': 'a.c', 'lnum': 5}, {'filename': 'b.c', 'lnum': 4}, {'filename': 'b.c', 'lnum': 6}], 'u')",
     "echo getqflist({'idx': 0})"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}])", "call setqflist([{'filename': 'a.c', 'lnum': 2}])", "call setqflist([], 'f')",
     "chistory"],
    ["call setqflist([], ' ', {'title': 'Empty'})", "echo S(getqflist({'all': 1}))"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}], ' ', 'My title')", "echo getqflist({'title': 1})"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}])", "call setqflist([], 'a', {'title': 'New'})", "echo getqflist({'title': 1})"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}])", "call setqflist([], 'a', {'context': {'x': [1, 2]}})",
     "echo S(getqflist({'context': 1}))"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1}, {'filename': 'a.c', 'lnum': 3}, {'filename': 'a.c', 'lnum': 5}])",
     "call setqflist([], 'a', {'idx': 2})", "echo getqflist({'idx': 0})", "call setqflist([], 'a', {'idx': '$'})",
     "echo getqflist({'idx': 0})", "echo setqflist([], 'a', {'idx': 0})", "echo setqflist([], 'a', {'idx': 'x'})",
     "echo setqflist([], 'a', {'idx': 99})", "echo getqflist({'idx': 0})"],
    ["call setqflist([], ' ', {'items': [{'filename': 'a.c', 'lnum': 2, 'text': 'item'}], 'title': 'It'})", "clist",
     "echo getqflist({'title': 1})"],
    ["call setqflist([], ' ', {'lines': ['a.c:3: from lines', 'b.c:2: two']})", "clist", "echo getqflist({'title': 1})"],
    ["call setqflist([], ' ', {'lines': ['a.c|3| x'], 'efm': '%f|%l| %m'})", "clist"],
    ["call setqflist([], ' ', {'lines': 'a.c:3: x'})"],
    ["call setqflist([], ' ', {'lines': ['a.c:3: x'], 'efm': 1})"],
    ["cgetexpr ['a.c:1: one']", "cgetexpr ['a.c:2: two']", "call setqflist([], 'a', {'nr': 1, 'title': 'First'})", "chistory"],
    ["cgetexpr ['a.c:1: one']", "call setqflist([], 'a', {'nr': '$', 'items': [{'filename': 'b.c', 'lnum': 2}]})", "clist"],
    ["cgetexpr ['a.c:1: one']", "call setqflist([], ' ', {'nr': '$', 'title': 'At end'})", "chistory"],
    ["cgetexpr ['a.c:1: one']", "echo setqflist([], 'a', {'nr': 5, 'title': 'x'})"],
    ["cgetexpr ['a.c:1: one']", "echo setqflist([], ' ', {'nr': 2, 'title': 'next'})", "chistory"],
    ["cgetexpr ['a.c:1: one']", "let id = getqflist({'id': 0}).id", "cgetexpr ['a.c:2: two']",
     "call setqflist([], 'r', {'id': id, 'items': [{'filename': 'a.c', 'lnum': 9}]})", "colder", "clist"],
    ["echo setqflist([], 'a', {'nr': '$', 'title': 'x'})", "chistory"],
    ["echo setqflist([], 'r', {'title': 'x'})", "chistory"],
    ["echo setqflist([], 'x')"],
    ["echo setqflist([], 'ab')"],
    ["echo setqflist([], 1)"],
    ["echo setqflist({})"],
    ["echo setqflist([], 'a', 1)"],
    ["echo setqflist([{'filename': 'a.c'}], ' ', {'title': 'x'})"],
    ["cgetexpr ['a.c:1: x']", "echo setqflist([], 'a', {'title': 1})", "echo setqflist([], 'a', {'items': 1})"],
    ["call setqflist([], ' ', {'context': 'a string'})", "echo S(getqflist({'context': 1}))"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 1, 'user_data': 'ud'}])", "echo getqflist()[0].user_data"],
    # location lists
    [f"lexpr {ERRS_EXPR}"],
    [f"lgetexpr {ERRS_EXPR}", "llist"],
    [f"lexpr {ERRS_EXPR}", "lnext", "lnext", "lprevious"],
    [f"lexpr {ERRS_EXPR}", "laddexpr ['b.c:6: more']", "llast"],
    [f"lexpr {ERRS_EXPR}", "lnfile", "lpfile", "lNfile"],
    [f"lexpr {ERRS_EXPR}", "ll 3", "lfirst", "lrewind 2"],
    [f"lgetexpr {ERRS_EXPR}", "edit a.c", "lbelow", "labove"],
    ["lexpr ['a.c:1: one']", "lexpr ['a.c:2: two']", "lolder", "lnewer", "lhistory"],
    ["lnext"],
    ["ll"],
    ["lolder"],
    ["llist"],
    ["lexpr ['a.c:1: one']", "split", "lnext", "echo getloclist(0, {'size': 0}) getloclist(2, {'size': 0})"],
    ["lexpr ['a.c:1: one', 'a.c:3: two']", "split", "lnext", "wincmd w", "echo getloclist(0, {'idx': 0})"],
    ["call setloclist(0, [{'filename': 'a.c', 'lnum': 4, 'text': 'loc'}])", "llist", "ll"],
    ["call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])", "call setloclist(0, [], 'f')", "lhistory"],
    ["echo setloclist(99, [])"],
    ["call setloclist(0, [], ' ', {'title': 'L'})", "echo S(getloclist(0, {'all': 1}))"],
    ["lgetexpr ['a.c:1: x']", "echo getloclist(win_getid(), {'size': 0})"],
    ["lexpr ['a.c:1: one']", "new", "echo S(getloclist(0))", "lnext"],
    # :cbuffer
    ["edit errs.txt", "cbuffer"],
    ["edit errs.txt", "cgetbuffer"],
    ["edit errs.txt", "2,4cbuffer"],
    ["edit errs.txt", "cgetbuffer", "4,5caddbuffer"],
    ["edit errs.txt", "lbuffer"],
    ["edit errs.txt", "let n = bufnr()", "edit a.c", "exe 'cbuffer' n"],
    ["cbuffer 99"],
    ["cbuffer x"],
    ["edit errs.txt", "1,9cbuffer"],
    ["badd errs.txt", "exe 'cbuffer' bufnr('errs.txt')"],
    ["edit errs.txt", "cbuffer", "echo getqflist({'title': 1})"],
    # :cfile
    ["cfile errs.txt"],
    ["cgetfile errs.txt", "echo &errorfile"],
    ["cgetfile errs.txt", "caddfile multi.txt"],
    ["lfile errs.txt", "llist"],
    ["cfile nothere.txt"],
    ["set errorfile=errs.txt", "cfile"],
    ["cgetfile errs.txt", "echo getqflist({'title': 1})"],
    # autocommands
    ["au QuickFixCmdPre * echo 'pre' expand('<amatch>') getqflist({'size': 0})",
     "au QuickFixCmdPost * echo 'post' expand('<amatch>') getqflist({'size': 0})", f"cexpr {ERRS_EXPR}"],
    ["au QuickFixCmdPre * echo 'pre' expand('<amatch>')", "au QuickFixCmdPost * echo 'post' expand('<amatch>')",
     "cgetexpr ['a.c:1: x']", "caddexpr ['a.c:2: y']", "lexpr ['a.c:3: z']", "lgetexpr ['a.c:3: z']", "laddexpr ['a.c:4: w']"],
    ["au QuickFixCmdPre * echo 'pre' expand('<amatch>')", "au QuickFixCmdPost * echo 'post' expand('<amatch>')", "cfile errs.txt",
     "cgetfile errs.txt", "caddfile errs.txt", "edit errs.txt", "cbuffer", "cgetbuffer", "caddbuffer", "lbuffer"],
    ["au QuickFixCmdPost cexpr call setqflist([], 'f')", "cexpr ['a.c:3: x']"],
    ["au QuickFixCmdPost cexpr cgetexpr ['b.c:2: from au']", "cexpr ['a.c:3: x']", "chistory"],
    ["au QuickFixCmdPre cexpr throw 'stop'", "try | cexpr ['a.c:3: x'] | catch | echo v:exception | endtry", "chistory"],
    ["au QuickFixCmdPost * echo 'post' expand('<amatch>') expand('<afile>')", "edit b.c", "cexpr ['a.c:3: x']"],
    # marks that follow edits
    ["cgetexpr ['a.c:3: x', 'a.c:6: y', 'b.c:2: z']", "edit a.c", "call append(1, ['new1', 'new2'])", "echo E(getqflist())"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "4,5delete", "echo E(getqflist())", "cnext"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "3delete", "cc", "clist"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "2,7delete", "echo E(getqflist())", "cc"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "6move 1", "echo E(getqflist())"],
    ["lgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "1delete", "echo E(getloclist(0))"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "1delete", "undo", "echo E(getqflist())"],
    ["cgetexpr ['a.c:3: x', 'a.c:6: y']", "edit a.c", "normal! 3GJ", "echo E(getqflist())"],
    # :cdo and its family
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "cdo s/foo/FOO/", "echo getline(1, '$')",
     "echo getbufline('a.c', 1, '$')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "cdo s/foo/FOO/", "echo getbufline('a.c', 1, '$')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "cfdo %s/foo/FOO/g",
     "echo getbufline('a.c', 1, '$') getbufline('b.c', 1, '$')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "2,3cdo echo line('.') bufname()"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "cdo echo line('.') bufname()"],
    ["set hidden", "cexpr ['a.c:2: x', 'none', 'b.c:1: z', 'b.c:4: w']", "cdo echo line('.') bufname()"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "2cfdo echo line('.') bufname()"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z', 'b.c:4: w']", "cfdo echo line('.') bufname()"],
    ["set hidden", "lexpr ['a.c:2: x', 'a.c:4: y', 'b.c:1: z']", "ldo echo line('.') bufname()", "lfdo echo line('.') bufname()"],
    ["cdo echo 1"],
    ["ldo echo 1"],
    ["cexpr ['none']", "cdo echo 1"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y']", "5cdo echo 1"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "$cdo echo line('.')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", ".,$cdo echo line('.')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "cnext", ".cdo echo line('.')"],
    ["set hidden", "cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "cdo if line('.') == 4 | throw 'stop' | endif"],
    ["set hidden", "cexpr ['a.c:2: x', 'b.c:4: y']", "edit errs.txt", "call setline(1, 'mod')", "cdo echo bufname()"],
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "echo 'x' | 2cc", "$-1cc"],
    # :make and :grep
    ["set makeprg=cat\\ errs.txt makeef=make.err", "make"],
    ["set makeprg=cat\\ errs.txt makeef=make.err", "make!", "echo S(getqflist({'size': 0, 'title': 0}))"],
    ["set makeprg=cat makeef=make.err", "make errs.txt"],
    ["set makeprg=cat makeef=make.err", "lmake errs.txt", "llist"],
    ["set makeprg=cat makeef=make.err shellpipe=>", "make errs.txt"],
    ["set makeprg=cat makeef=make.err shellpipe=>%s\\ #%%", "make errs.txt"],
    ["set makeprg=true makeef=make.err", "make"],
    ["set makeprg=cat\\ multi.txt makeef=make.err", "set efm=%EError\\ %n\\ in\\ %f\\ line\\ %l,%C\\ \\ %m,%Z\\ \\ end", "make", "clist"],
    ["au QuickFixCmdPre * echo 'pre' expand('<amatch>')", "au QuickFixCmdPost * echo 'post' expand('<amatch>')",
     "set makeprg=cat\\ errs.txt makeef=make.err", "make"],
    ["set grepprg=grep\\ -n\\ $*\\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m", "grep foo a.c b.c"],
    ["set grepprg=grep\\ -n\\ $*\\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m", "grep! foo a.c", "grepadd bar a.c b.c", "clist"],
    ["set grepprg=grep\\ -n\\ $*\\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m", "lgrep foo b.c", "lgrepadd bar b.c", "llist"],
    ["set grepprg=grep\\ -n\\ $*\\ /dev/null makeef=make.err grepformat=%f:%l:%c:%m", "grep nomatch a.c"],
    ["set grepprg=internal", "grep foo a.c b.c", "clist"],
    ["set grepprg=internal", "lgrep bar *.c", "llist"],
    ["set grepformat=%f:%l:%m makeef=make.err grepprg=grep\\ -n\\ $*\\ /dev/null", "grep a5 a.c", "clist"],
    # :vimgrep
    ["vimgrep foo a.c b.c"],
    ["vimgrep /foo/ a.c b.c", "clist"],
    ["vimgrep /foo/j a.c b.c", "clist"],
    ["vimgrep /o/g a.c", "clist"],
    ["vimgrep /o/gj a.c", "clist"],
    ["2vimgrep /foo/ a.c b.c", "clist"],
    ["vimgrep /nomatch/ a.c b.c"],
    ["vimgrep /foo/ nothere.c"],
    ["vimgrep"],
    ["vimgrep /foo/"],
    ["vimgrep foo a.c", "vimgrepadd bar b.c", "clist"],
    ["lvimgrep foo a.c", "lvimgrepadd /b3/ b.c", "llist"],
    ["vimgrep /int a/ **/*.c", "clist"],
    ["vimgrep /c2/ sub/*.c", "clist"],
    ["edit b.c", "call setline(1, 'int b1 = foo; modified')", "set hidden", "edit a.c", "vimgrep /modified/ b.c", "clist"],
    ["vimgrep /foo/ a.c", "echo getqflist({'title': 1})"],
    ["au QuickFixCmdPre * echo 'pre' expand('<amatch>')", "au QuickFixCmdPost * echo 'post' expand('<amatch>')",
     "vimgrep foo a.c", "lvimgrep foo a.c", "vimgrepadd foo b.c"],
    ["let @/ = 'bar'", "vimgrep // a.c b.c", "clist"],
    ["vimgrep /foo/ a.c", "echo buflisted('a.c') bufloaded('b.c')"],
    ["vimgrep /b3/ b.c", "echo bufloaded('b.c') buflisted('b.c')"],
    ["vimgrep /b3/j b.c", "echo bufloaded('b.c') buflisted('b.c')"],
    ["vimgrep /zzz/ b.c", "echo bufexists('b.c')"],
    ["edit b.c", "call setline(1, 'x')", "vimgrep /foo/ a.c"],
    # the autocommands of the dummy buffers of :vimgrep
    ["call AU()", "vimgrep /foo/j a.c b.c"],
    ["call AU()", "vimgrep /zzz/ b.c"],
    ["call AU()", "vimgrep /b3/ b.c"],
    ["call AU()", "vimgrep /foo/ a.c b.c"],
    ["call AU()", "vimgrep /foo/ nothere.c"],
    ["call AU()", "vimgrep /foo/ sub"],
    ["edit a.c", "set hidden", "enew", "call AU()", "vimgrep /foo/ a.c b.c"],
    ["au BufReadPost b.c call setline(1, 'int foo = 1;')", "vimgrep /foo = 1/ b.c", "clist"],
    ["call AU()", "hide vimgrep /foo/j a.c b.c", "echo bufloaded('a.c') bufloaded('b.c') buflisted('b.c')", "ls!"],
    ["hide vimgrep /zzz/ a.c", "echo bufloaded('a.c') bufexists('a.c') buflisted('a.c')"],
    ["set bufhidden=unload", "hide vimgrep /foo/j a.c b.c", "echo bufloaded('a.c') bufloaded('b.c')"],
    ["call AU() | au! FileType", "vimgrep /foo/ a.c", "echo buflisted('a.c')", "cnext", "edit #"],
    ["call AU() | au! FileType", "vimgrep /b3/j b.c", "echo buflisted('b.c')", "exe \"normal 2\\<C-^>\"", "echo buflisted('b.c')"],
    ["vimgrep /b3/j b.c", "call setpos(\"'B\", [bufnr('b.c'), 2, 1, 0])", "call AU() | au! FileType", "normal 'B",
     "echo buflisted('b.c')"],
    ["badd b.c", "echo setpos(\"'a\", [bufnr('b.c'), 3, 2, 0]) setpos(\"'<\", [bufnr('b.c'), 1, 1, 0]) setpos(\"'x\", [99, 1, 1, 0])",
     "echo setpos(\"'C\", [bufnr('b.c'), 4, 1, 0]) getpos(\"'C\") getcharpos(\"'C\") getpos(\"'a\")", "buffer b.c", "echo getpos(\"'a\") getpos(\"'C\")",
     "call setpos(\"'a\", [bufnr('a.c'), 0, 1, 0])", "buffer a.c", "echo getpos(\"'a\")"],
    ["au FileType * echo 'ft' expand('<amatch>')", "au BufReadPost *.c setlocal filetype=c", "vimgrep /foo/ a.c b.c"],
    ["au BufReadPre b.c cexpr []", "vimgrep /foo/ a.c b.c", "clist"],
    ["au BufReadPost b.c cgetexpr ['x']", "vimgrep /foo/ a.c b.c", "clist"],
    # :ltag
    ["call writefile(['foo\ta.c\t/^int a2 = foo;$/', 'foo\tb.c\t/^int b1 = foo;$/', 'main\ta.c\t5'], 'tags')", "ltag foo", "llist",
     "echo getloclist(0, {'title': 1})"],
    ["call writefile(['foo\ta.c\t/^int a2 = foo;$/', 'foo\tb.c\t/^int b1 = foo;$/', 'main\ta.c\t5'], 'tags')", "ltag main", "llist"],
    ["call writefile(['foo\ta.c\t/^int a2 = foo;$/', 'foo\tb.c\t/^int b1 = foo;$/', 'main\ta.c\t5'], 'tags')", "ltag /^fo", "llist",
     "lnext"],
    ["call writefile(['foo\ta.c\t/^int a2 = foo;$/', 'foo\tb.c\t/^int b1 = foo;$/', 'main\ta.c\t5'], 'tags')", "ltag nothere"],
    ["call writefile(['foo\ta.c\t/^int a2 = foo;$/', 'foo\tb.c\t/^int b1 = foo;$/', 'main\ta.c\t5'], 'tags')", "ltag foo", "ltag main",
     "lhistory", "echo gettagstack().length"],
    # ranges of the quickfix list
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "echo 'n'", "2,3clist"],
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", ".cc"],
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "cnext", "-cc"],
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "5cc"],
    ["cexpr ['a.c:2: x', 'a.c:4: y', 'a.c:6: z']", "0cnext"],
]

POOL = [
    "cnext", "cprevious", "cfirst", "clast", "cnfile", "cpfile", "2cnext", "cc 2", "cc", "colder", "cnewer", "chistory", "clist",
    "clist!", "lnext", "lprevious", "llist", "lolder", "edit a.c", "edit b.c", "3", "6", "cbelow", "cabove", "lbelow",
    "cexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z']", "cgetexpr ['b.c:4: p', 'none', 'a.c:9: q']", "caddexpr ['sub/c.c:2: r']",
    "lexpr ['a.c:7: l1', 'b.c:2: l2']", "laddexpr ['a.c:1: l3']", "call setqflist([], 'r', {'title': 'R'})",
    "call setqflist([{'filename': 'b.c', 'lnum': 5, 'text': 's'}], 'a')", "call setloclist(0, [{'filename': 'a.c', 'lnum': 4}])",
    "call setqflist([], 'f')", "split", "close", "wincmd w", "call append(0, 'added')", "1delete", "set hidden",
    "set efm=%f:%l:%m", "set efm&", "cdo echo line('.')", "vimgrep /foo/ a.c b.c", "lvimgrep /a/ b.c",
]


def random_cases(seed, count):
    rnd = random.Random(seed)
    out = []
    for _ in range(count):
        start = rnd.choice(["cgetexpr ['a.c:2: x', 'a.c:5: y', 'b.c:3: z', 'junk']", "cexpr ['b.c:1: one', 'a.c:8: two']",
                            "lgetexpr ['a.c:3: x', 'b.c:6: y']"])
        out.append(["set hidden"] * rnd.randint(0, 1) + [start] + [rnd.choice(POOL) for _ in range(rnd.randint(2, 6))])
    return out


# The windows: their place and size, the buffer of each, its options and `w:quickfix_title`, and the lines of every quickfix buffer.
STATE_WIN = ("echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.')"
             " | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'),"
             " getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix,"
             " getwininfo(win_getid(w))[0].loclist, win_gettype(w)]})"
             " | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'})"
             " | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor"
             " | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0")

QFTF = ("func Tf(info)\n  let l = a:info.quickfix ? getqflist({'id': a:info.id, 'items': 0}).items"
        " : getloclist(a:info.winid, {'id': a:info.id, 'items': 0}).items\n"
        "  return map(range(a:info.start_idx - 1, a:info.end_idx - 1), {_, i -> 'T' . i . ' ' . l[i].text})\nendfunc")

WIN_FIXED = [
    ["copen"],
    ["cwindow"],
    [f"cexpr {ERRS_EXPR}", "cwindow"],
    [f"cexpr {ERRS_EXPR}", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen 4"],
    [f"cexpr {ERRS_EXPR}", "copen", "cclose"],
    [f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "cclose"],
    [f"cexpr {ERRS_EXPR}", "copen", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "cwindow"],
    [f"cexpr {ERRS_EXPR}", "copen", "call setqflist([], 'f')", "cwindow"],
    ["cexpr ['noise', 'more noise']", "cwindow"],
    ["cexpr ['noise', 'more noise']", "copen", "cwindow"],
    [f"cexpr {ERRS_EXPR}", "vert copen"],
    [f"cexpr {ERRS_EXPR}", "split", "topleft copen"],
    [f"cexpr {ERRS_EXPR}", "vsplit", "copen"],
    [f"cexpr {ERRS_EXPR}", "vsplit", "botright copen 3"],
    [f"cexpr {ERRS_EXPR}", "copen", "cnext", "cnext"],
    [f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "clast"],
    [f"cexpr {ERRS_EXPR}", "copen", "3", "exe \"normal \\<CR>\""],
    [f"cexpr {ERRS_EXPR}", "copen", "4", "exe \"normal \\<CR>\""],
    [f"cexpr {ERRS_EXPR}", "copen", "2", "exe \"normal \\<C-W>\\<CR>\""],
    [f"cexpr {ERRS_EXPR}", "copen", "2", ".cc"],
    [f"cexpr {ERRS_EXPR}", "copen", "exe \"normal \\<C-W>s\""],
    [f"cexpr {ERRS_EXPR}", "copen", "exe \"normal \\<C-W>v\""],
    [f"cexpr {ERRS_EXPR}", "copen", "cexpr ['b.c:2: new list']"],
    [f"cexpr {ERRS_EXPR}", "cexpr ['b.c:2: new list']", "copen", "colder"],
    [f"cexpr {ERRS_EXPR}", "copen", "caddexpr ['b.c:4: added']"],
    [f"cexpr {ERRS_EXPR}", "copen", "call setqflist([], 'a', {'title': 'New title'})"],
    [f"cexpr {ERRS_EXPR}", "copen", "call setqflist([{'filename': 'b.c', 'lnum': 2, 'col': 3, 'type': 'W', 'nr': 7, 'text': 'typed'}], 'a')"],
    ["call setqflist([{'filename': 'a.c', 'lnum': 2, 'end_lnum': 4, 'col': 3, 'end_col': 6, 'text': 'range'},"
     " {'filename': 'a.c', 'lnum': 5, 'col': 2, 'vcol': 1, 'type': 'e', 'nr': 12, 'text': 'virt'},"
     " {'filename': 'b.c', 'pattern': '^int b3', 'text': 'pat'}, {'module': 'Mod', 'filename': 'a.c', 'lnum': 1, 'text': 'module'},"
     " {'text': 'only text'}, {'filename': 'b.c', 'lnum': 3, 'text': \"multi\\n  line\\ttab\"}])", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "cbottom"],
    [f"cexpr {ERRS_EXPR}", "copen", "1", "wincmd p", "cbottom"],
    [f"lexpr {ERRS_EXPR}", "lopen"],
    [f"lexpr {ERRS_EXPR}", "lwindow"],
    ["lopen"],
    ["lwindow"],
    [f"lexpr {ERRS_EXPR}", "lopen", "lclose"],
    [f"lexpr {ERRS_EXPR}", "lopen", "wincmd p", "lclose"],
    [f"lexpr {ERRS_EXPR}", "lopen", "3", "exe \"normal \\<CR>\""],
    [f"lexpr {ERRS_EXPR}", "lopen", "lnext"],
    [f"lexpr {ERRS_EXPR}", "lopen", "lopen"],
    [f"lexpr {ERRS_EXPR}", "lopen", "echo getloclist(0, {'size': 0}).size", "close", "echo getloclist(0, {'size': 0}).size"],
    [f"lexpr {ERRS_EXPR}", "lopen", "wincmd p", "close", "echo winnr('$')"],
    [f"lexpr {ERRS_EXPR}", "split", "lopen"],
    [f"lexpr {ERRS_EXPR}", f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "lopen"],
    [f"cexpr {ERRS_EXPR}", "copen", "lopen"],
    [f"lexpr {ERRS_EXPR}", "lopen", "exe \"normal \\<C-W>\\<CR>\""],
    [f"lexpr {ERRS_EXPR}", "lopen", "call setloclist(0, [], 'a', {'title': 'LL'})"],
    [f"lexpr {ERRS_EXPR}", "lopen", "wincmd p", "call setloclist(0, [], 'a', {'title': 'LL'})"],
    [QFTF, "set quickfixtextfunc=Tf", f"cexpr {ERRS_EXPR}", "copen"],
    [QFTF, f"cexpr {ERRS_EXPR}", "call setqflist([], 'a', {'quickfixtextfunc': 'Tf'})", "copen"],
    [QFTF, "set quickfixtextfunc=Tf", f"lexpr {ERRS_EXPR}", "lopen"],
    [QFTF, "set quickfixtextfunc=Tf", f"cexpr {ERRS_EXPR}", "copen", "caddexpr ['b.c:4: added']"],
    ["set quickfixtextfunc={i->['lambda']}", "cexpr ['a.c:2: x', 'b.c:3: y']", "copen"],
    ["set quickfixtextfunc={i->['short']}", "cexpr ['a.c:2: x', 'b.c:3: y']", "copen"],
    ["set quickfixtextfunc={i->42}", "cexpr ['a.c:2: x']", "copen"],
    ["au FileType qf echo 'ft' expand('<amatch>')", "au BufReadPost quickfix echo 'brp' expand('<amatch>')",
     "au BufWinEnter quickfix echo 'bwe'", f"cexpr {ERRS_EXPR}", "copen", "cclose", "copen"],
    ["au QuickFixCmdPost * echo 'post' expand('<amatch>')", f"cexpr {ERRS_EXPR}", "copen", "cexpr ['a.c:1: z']"],
    [f"cexpr {ERRS_EXPR}", "copen", "setlocal modifiable", "call setline(1, 'changed')", "cnext"],
    [f"cexpr {ERRS_EXPR}", "copen", "echo &l:statusline"],
    [f"cexpr {ERRS_EXPR}", "copen", "echo getqflist({'winid': 0}).winid == win_getid() getqflist({'qfbufnr': 0}).qfbufnr == bufnr()"],
    [f"cexpr {ERRS_EXPR}", "copen", "cclose", "echo getqflist({'qfbufnr': 0}).qfbufnr == bufnr('$')", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "bwipe", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "quit", "copen"],
    [f"cexpr {ERRS_EXPR}", "copen", "only", "cnext"],
    [f"cexpr {ERRS_EXPR}", "set switchbuf=split", "copen", "3", "exe \"normal \\<CR>\""],
    [f"cexpr {ERRS_EXPR}", "set switchbuf=useopen", "split b.c", "wincmd t", "copen", "4", "exe \"normal \\<CR>\""],
    [f"cexpr {ERRS_EXPR}", "copen", "cdo echo line('.')"],
    [f"cexpr {ERRS_EXPR}", "copen", "set nowrap", "chistory"],
    [f"cexpr {ERRS_EXPR}", "copen", "edit b.c"],
    [f"cexpr {ERRS_EXPR}", "copen", "wincmd p", "edit b.c", "cnext"],
    ["vimgrep /foo/ a.c b.c", "copen"],
    ["vimgrep /foo/j a.c b.c", "cwindow"],
    # the snapshot of the layout the quickfix window restores when it closes
    ["split", "resize 5", f"cexpr {ERRS_EXPR}", "copen", "cclose"],
    ["split", f"cexpr {ERRS_EXPR}", "copen", "cclose"],
    ["split", f"cexpr {ERRS_EXPR}", "copen", "resize 3", "cclose"],
    ["split", f"cexpr {ERRS_EXPR}", "copen", "wincmd t", "cclose"],
    ["split", f"cexpr {ERRS_EXPR}", "copen", "wincmd t", "resize 2", "cclose"],
    ["split", f"cexpr {ERRS_EXPR}", "copen", "split", "cclose"],
    ["split", "split", f"cexpr {ERRS_EXPR}", "copen", "wincmd t", "close", "cclose"],
    ["vsplit", "vertical resize 20", f"cexpr {ERRS_EXPR}", "copen", "cclose"],
    ["vsplit", f"cexpr {ERRS_EXPR}", "copen", "wincmd t", "vertical resize 10", "wincmd b", "close"],
    ["split", f"lexpr {ERRS_EXPR}", "resize 4", "lopen", "lclose"],
    ["split", "resize 4", f"cexpr {ERRS_EXPR}", "copen", "exe \"normal \\<CR>\"", "cclose"],
]

WIN_POOL = [
    "copen", "cclose", "cwindow", "cbottom", "lopen", "lclose", "lwindow", "cnext", "cprevious", "lnext", "colder", "cnewer",
    "wincmd p", "wincmd w", "wincmd t", "wincmd b", "split", "close", "only", "2", "4", "exe \"normal \\<CR>\"",
    "exe \"normal \\<C-W>\\<CR>\"", f"cexpr {ERRS_EXPR}", "cexpr ['b.c:2: p', 'a.c:6: q']", "caddexpr ['sub/c.c:1: r']",
    "lexpr ['a.c:7: l1', 'b.c:2: l2']", "call setqflist([], 'f')", "call setqflist([], 'a', {'title': 'T'})", "copen 3",
    "set hidden",
]


def win_random_cases(seed, count):
    rnd = random.Random(seed)
    return [[rnd.choice(WIN_POOL) for _ in range(rnd.randint(2, 7))] for _ in range(count)]


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].isdigit() else "list"
    args = [a for a in sys.argv[1:] if a.isdigit()]
    seed = int(args[0]) if args else 1
    count = int(args[1]) if len(args) > 1 else 150
    out = []
    if mode == "list":
        for lines in FIXED + random_cases(seed, count):
            out.append("\n".join([FILES, SORT, "e a.c", *lines, STATE]))
    elif mode == "win":
        for lines in WIN_FIXED + win_random_cases(seed, count):
            out.append("\n".join([FILES, "e a.c", *lines, STATE_WIN]))
    else:
        sys.exit(f"unknown mode {mode}")
    print('\n"---\n'.join(out))


main()
