#!/usr/bin/env python3
"""Writes the cases of the corpus `virtualedit` to stdout (record them with tools/vimscript_oracle.py).

Usage: python3 -I tools/virtualedit_cases.py > crates/rim/src/editor/script/cases/virtualedit.vim
"""
import json
import random

HELP = """function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction"""

CASES = []

def add(lines):
    CASES.append("\n".join(HELP.splitlines() + lines))

# option semantics
add(["set ve=all", "echo &ve &l:ve &g:ve", "setlocal ve=onemore", "echo &ve &l:ve &g:ve", "set ve=insert", "echo &ve &l:ve &g:ve", "setlocal ve=none", "echo &ve &l:ve &g:ve", "set ve=NONE", "echo &ve &l:ve &g:ve"])
add(["set ve=bl", "echo &ve"])
add(["set ve=block,insert", "echo &ve", "set ve+=all", "echo &ve", "set ve-=insert", "echo &ve", "set ve=all,", "echo &ve", "set ve=,all", "echo &ve"])
add(["setlocal ve=all", "set ve=onemore", "echo &ve &l:ve &g:ve", "setlocal ve=", "echo &ve &l:ve &g:ve", "setglobal ve=insert", "echo &ve &l:ve &g:ve"])
add(["set ve=all", "echo &l:ve", "let &l:ve = 'onemore'", "echo &ve &l:ve", "let &g:ve = 'insert'", "echo &ve &l:ve"])

# explicit motion probes
probe = [
    ["call setline(1, ['abc','abcde',''])", "set ve=all", "call cursor(1,1)", "normal! $", "echo St()", "normal! j", "echo St()", "normal! 10l", "echo St()", "normal! h", "echo St()", "normal! k", "echo St()"],
    ["call setline(1, ['abc','abcde',''])", "set ve=onemore", "call cursor(1,1)", "normal! $", "echo St()", "normal! 5l", "echo St()", "normal! j", "echo St()"],
    ["call setline(1, ['abc','abcde',''])", "set ve=all", "call cursor(1,1)", "normal! 3|", "echo St()", "normal! 10|", "echo St()", "normal! 0", "echo St()", "normal! ^", "echo St()"],
    ["call setline(1, [\"\\tabc\", \"a\\tb\", 'abc'])", "set ve=all", "call cursor(1,1)", "normal! 3l", "echo St()", "normal! h", "echo St()", "normal! l", "echo St()", "normal! j", "echo St()", "normal! j", "echo St()"],
    ["call setline(1, [\"\\tabc\", \"a\\tb\", 'abc'])", "set ve=onemore", "call cursor(1,1)", "normal! 12l", "echo St()", "normal! j", "echo St()", "normal! h", "echo St()"],
    ["call setline(1, ['abc','abcde',''])", "set ve=all", "call setpos('.', [0, 1, 2, 2])", "echo getpos('.') getcurpos() virtcol('.')", "let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]", "call cursor([1, 2, 2, 3])", "echo getcurpos()", "let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]", "call cursor(1, 2, 2)", "echo getcurpos()"],
    ["call setline(1, [\"a\\tb\", 'abcdef'])", "set ve=all", "call cursor([1, 2, 2, 4])", "echo St()", "normal! j", "echo St()", "normal! k", "echo St()", "normal! $", "echo St()", "normal! j", "echo St()"],
    ["call setline(1, ['abcdef', 'abc', ''])", "set ve=all", "call cursor(1,2)", "normal! 4l", "echo St()", "normal! 2j", "echo St()", "normal! gg", "echo St()", "normal! G", "echo St()", "normal! gm", "echo St()"],
    ["call setline(1, ['abc', 'abcdefgh', ''])", "set ve=all", "call cursor(1,1)", "normal! 0gm", "echo St()", "normal! g0", "echo St()", "normal! g$", "echo St()", "normal! G", "echo St()", "normal! gM", "echo St()"],
    ["call setline(1, ['abc', 'abcdefgh', ''])", "set ve=onemore", "call cursor(1,1)", "normal! 2l", "echo St()", "normal! 3l", "echo St()", "normal! j", "echo St()"],
    ["call setline(1, ['abc', 'abcdefgh', ''])", "set ve=all", "call cursor(1,2)", "execute \"normal! waj\"", "echo St()"],
    ["call setline(1, ['abc', 'abcdefgh', ''])", "set ve=all", "call cursor(1,2)", "normal! vll", "echo St() normalmode()", "normal! j", "echo St()", "normal! $", "echo St()", "normal! <Esc>", "echo St()"],
]
for p in probe:
    add(p)

# random motion sequences
rnd = random.Random(20261220)
VES = ["", "all", "onemore", "block", "insert", "all,onemore", "none", "block,insert"]
MOVES = ["l", "h", "$", "|5", "|20", "j", "k", "2l", "3h", "0", "^", "gg", "G", "gm", "g0", "g$", "3j", "2k", "5|", "$", "j", "l"]
def line():
    k = rnd.choice(["ascii", "tabs", "wide", "empty"])
    n = rnd.randint(0, 7)
    if k == "ascii":
        return "".join(rnd.choice("abcdef") for _ in range(n))
    if k == "tabs":
        return "".join(rnd.choice(["a", "b", "\t", " "]) for _ in range(n))
    if k == "wide":
        return "".join(rnd.choice(["a", "é", "日", "b"]) for _ in range(n))
    return ""
for _ in range(130):
    ve = rnd.choice(VES)
    lines = [line() for _ in range(rnd.randint(1, 4))]
    body = [f"call setline(1, {json.dumps(lines)})", f"set ve={ve}"]
    l = rnd.randint(1, len(lines))
    c = rnd.randint(1, max(1, len(lines[l-1])) + 1)
    body += [f"call cursor({l}, {c})", "echo St()"]
    for _ in range(6):
        body.append(f"normal! {rnd.choice(MOVES)}")
        body.append("echo St()")
    add(body)

# random positions via setpos/cursor/winsaverestore
for _ in range(30):
    lines = [("".join(rnd.choice("abcdef\t ") for _ in range(rnd.randint(0, 6))) or "abc") for _ in range(2)]
    ve = rnd.choice(["", "all", "onemore"])
    body = [f"call setline(1, {json.dumps(lines)})", f"set ve={ve}"]
    ln = rnd.randint(1, len(lines))
    col = rnd.randint(1, max(1, len(lines[ln-1])) + 1)
    add_ = rnd.choice([0, 0, 1, 2, 4])
    kind = rnd.choice(["setpos", "cursor", "winrest"])
    if kind == "setpos":
        body.append(f"call setpos('.', [0, {ln}, {col}, {add_}])")
    elif kind == "cursor":
        body.append(f"call cursor([{ln}, {col}, {add_}])")
    else:
        body.append(f"call winrestview({{'lnum': {ln}, 'col': {col - 1}, 'coladd': {add_}}})")
    body += ["echo St()", "normal! l", "echo St()", "normal! h", "echo St()", "normal! j", "echo St()"]
    add(body)

# editing with 'virtualedit': coladvance_force, Insert/Replace past the end, put, r, x and d
def edit_case(*lines):
    add(["echo getline(1,'$')"] + list(lines) + ["echo getline(1,'$')", "echo St()"])

edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"iX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"iXY\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=insert", "call cursor(1,1)", "call feedkeys(\"i\\<Right>\\<Right>\\<Right>\\<Right>X\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=insert", "call cursor(1,1)", "call feedkeys(\"i\\<Right>\\<Right>\\<Right>\\<Right>\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"i\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"iX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"aX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"AX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"IX\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"iX\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"aX\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"AX\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"RX\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"gRX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"RX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"gRX\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"rX\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"3rX\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"rX\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"i\\<CR>X\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"i\\<CR>X\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call setreg('a', 'Z')", "call feedkeys(\"ip\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call setreg('\"', 'Z')", "call feedkeys(\"p\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call setreg('\"', 'Z')", "call feedkeys(\"P\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call setreg('\"', 'Z')", "call feedkeys(\"p\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call setreg('\"', 'Z')", "call feedkeys(\"P\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call setreg('a', 'XY')", "call feedkeys(\"i\\<C-R>a\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"x\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"dl\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 3l", "call feedkeys(\"x\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 1l", "call feedkeys(\"x\", \"x\")")
edit_case("call setline(1, 'abcdef')", "set ve=all", "call winrestview({'lnum':1,'col':2,'coladd':1})", "call feedkeys(\"x\", \"x\")")
edit_case("call setline(1, 'abcdef')", "set ve=all", "call winrestview({'lnum':1,'col':2,'coladd':1})", "call feedkeys(\"d$\", \"x\")")
edit_case("call setline(1, 'abc def')", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"dw\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 3l", "call feedkeys(\"dl\", \"x\")")
edit_case("call setline(1, ['abcdef','xyz'])", "set ve=all", "call winrestview({'lnum':1,'col':2,'coladd':1})", "call feedkeys(\"dd\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "call feedkeys(\"iX\\<Esc>\", \"x\")")
edit_case("call setline(1, ['abc','abcdef'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"i\\<Down>X\\<Esc>\", \"x\")")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys(\"x\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=insert", "call cursor(1,1)", "call feedkeys(\"i\\<Right>\\<Right>\\<Right>\\<Right>\\<Left>X\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"i\\<Home>X\\<Esc>\", \"x\")")
edit_case("call setline(1, 'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys(\"i\\<End>X\\<Esc>\", \"x\")")

# step 2: word motions, %, y, case operators, J, multi-line delete with coladd
edit_case("call setline(1,['abc def','xyz'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! w")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! e")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,7)", "normal! 2h", "normal! b")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! W")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! E")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,7)", "normal! 2h", "normal! B")
edit_case("call setline(1, \"a\\tb c\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! w")
edit_case("call setline(1, '(abc) def')", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! %")
edit_case("call setline(1, '(abc)')", "set ve=all", "call cursor(1,1)", "normal! 8l", "normal! %")
edit_case("call setline(1, \"a\\t(b)\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! %")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('dw', 'x')")
edit_case("call setline(1,'ABC DEF')", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('guw', 'x')")
edit_case("call setline(1,'a\\tb c')", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('cwX\\<Esc>', 'x')")
edit_case("call setline(1,'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! yl", "echo string(getreg('\"'))")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! yl", "echo string(getreg('\"'))")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! y$", "echo string(getreg('\"'))")
edit_case("call setline(1, \"a\\tb c\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! yw", "echo string(getreg('\"'))")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! yj", "echo string(getreg('\"'))")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! yj", "echo string(getreg('\"'))")
edit_case("call setline(1,['abc def','ghi'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "normal! yw", "echo string(getreg('\"'))")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 2l", "normal! yw", "normal! $", "call feedkeys('p', 'x')")
edit_case("call setline(1,'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('~', 'x')")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('~', 'x')")
edit_case("call setline(1,'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('g~l', 'x')")
edit_case("call setline(1,'abc')", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('gUl', 'x')")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('gUl', 'x')")
edit_case("call setline(1,'a日b')", "set ve=all", "call cursor(1,1)", "normal! 1l", "call feedkeys('gUl', 'x')")
edit_case("call setline(1,'ABC DEF')", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('g~e', 'x')")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('J', 'x')")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('J', 'x')")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('gJ', 'x')")
edit_case("call setline(1,'a日b')", "set ve=all", "call cursor(1,1)", "normal! 1l", "call feedkeys('gJ', 'x')")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('dj', 'x')")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('d}', 'x')")
edit_case("call setline(1,['a\\tb','cdef'])", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('d}', 'x')")
edit_case("call setline(1, \"a\\tb\")", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('dj', 'x')")
edit_case("call setline(1,['a\\tb','cdef'])", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('y}', 'x')", "echo string(getreg('\"'))")
edit_case("call setline(1,['abc','def'])", "set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('y}', 'x')", "echo string(getreg('\"'))")
edit_case("call setline(1,'abc def')", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('d}', 'x')")
edit_case("call setline(1,['abc def','xyz'])", "set ve=all", "call cursor(1,1)", "normal! 2l", "call feedkeys('J', 'x')")

print('\n"---\n'.join(CASES))
