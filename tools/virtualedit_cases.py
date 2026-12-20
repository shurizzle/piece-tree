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

# step 3: b:changedtick of multi-line virtual deletes (`truncate_line`, `del_lines`, `del_bytes`, `do_join`)
def tick_case(lines, keys):
    add(["call setline(1, %s)" % json.dumps(lines), "set ve=all", "call cursor(1, 1)", "normal! 5l",
         "let t = b:changedtick", "call feedkeys(%s, 'x')" % json.dumps(keys), "echo b:changedtick - t", "echo getline(1, '$')", "echo St()"])

tick_case(["abc", "def", ""], "vjjd")
tick_case(["abc", "def", "ghi"], "vjjd")
tick_case(["abc", "def"], "vjd")

# step 2: Visual anchor coladd, '< '>, gv, o, charwise Visual past end d/y/c
def vis_case(lines, setup, keys, extra=()):
    add([f"call setline(1, {json.dumps(lines)})", *setup,
         f'call feedkeys("{keys}", "x")',
         "echo getpos('v') getpos('.') getpos(\"'<\") getpos(\"'>\") getcurpos() mode()",
         "echo getline(1, '$')", "echo string(getreg('\"')) getregtype('\"')",
         "echo St()", *extra])

V = 'set ve=all'
# v + l past end (ve=all)
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vlll')
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllll')
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vlllll')
vis_case(['abc'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vll')
# v + l past end (no virtualedit; visual_past allows the NUL)
vis_case(['abc'], ['call cursor(1, 1)'], 'vlll')
vis_case(['abc'], ['call cursor(1, 1)'], 'vllll')
vis_case(['abc'], ['set ve=onemore', 'call cursor(1, 1)'], 'vllll')
# charwise Visual y/d/c past end
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllly')
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vlllld')
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllllcX\\<Esc>')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vlllly')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vllllld')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vllllcX\\<Esc>')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vjd')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vjy')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vjcX\\<Esc>')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjd')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjy')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjcX\\<Esc>')
# v$ at col 0 and from virtual position
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'v$d')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'v$y')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'v$cX\\<Esc>')
vis_case(['abc', 'def'], ['call cursor(1, 1)'], 'v$d')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'v$d')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'v$y')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'v$cX\\<Esc>')
vis_case(['abc', 'def'], ['set sel=exclusive', V, 'call cursor(1, 1)'], 'vllld')
vis_case(['abc', 'def'], ['set sel=exclusive', V, 'call cursor(1, 1)'], 'v$d')
# o swaps coladd
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllllo')
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllllod')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjo')
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjoy')
# '< '> and gv coladd
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vlll\\<Esc>', ['normal! gv'])
vis_case(['abc'], [V, 'call cursor(1, 1)'], 'vllll\\<Esc>', ['normal! gv'])
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vlll\\<Esc>', ['normal! gv'])
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vjd\\<Esc>', ['normal! gv'])
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)'], 'vllllo\\<Esc>', ['normal! gv'])
vis_case(['abc', 'def'], [V, 'call cursor(1, 1)', 'normal! 5l'], 'vjl\\<Esc>', ['normal! gv', 'normal! gv'])
# setpos of the visual marks with coladd
add(["call setline(1, ['abc', 'def'])", V, "call setpos(\"'<\", [0, 1, 4, 0])", "echo getpos(\"'<\")", "call setpos(\"'<\", [0, 1, 3, 2])", "echo getpos(\"'<\")", "call setpos(\"'>\", [0, 2, 4, 1])", "echo getpos(\"'>\")", "normal! gv", "echo getpos('v') getcurpos() mode()"])



# step 1: Visual block past end (block corners, block_prep, block y/d/o/O/$)
def blk_case(lines, setup, keys, extra=()):
    add([f"call setline(1, {json.dumps(lines)})", *setup,
         f'call feedkeys("{keys}", "x")',
         "echo getpos('v') getpos('.') getcurpos() mode()",
         "echo getline(1, '$')", "echo string(getreg('\"')) getregtype('\"')",
         "echo getpos(\"'[\") getpos(\"']\")",
         "echo St()", *extra])

A = 'set ve=all'
B = 'set ve=block'
# block yank
VBL = '\\<C-v>'
blk_case(['abc'], [A, 'call cursor(1, 1)'], VBL + '4ly')
blk_case(['abc'], [A, 'call cursor(1, 1)'], VBL + '4lly')
blk_case(['abc'], [A, 'call cursor(1, 1)'], VBL + '4ll$y')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '4l2j5ly')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '4l2j5ly')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j$y')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j$y')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '4l2j$y')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '4l2j$y')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jy')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jy')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'j$y')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'j$y')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + 'j4ly')
blk_case(['a\tb', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['a\tb', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['a日b', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['a日b', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['', 'abcdef', ''], [A, 'call cursor(1, 1)'], VBL + '2l2j5ly')
blk_case(['', 'abcdef', ''], [A, 'call cursor(1, 1)'], VBL + '2lj$y')
blk_case(['abc', 'abcdef', 'ab'], [A, 'set sel=exclusive', 'call cursor(1, 1)'], VBL + '2l2j5ly')
# block delete
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '4l2j$d')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '4l2j$d')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j$d')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jd')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jd')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'j$d')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'j$d')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + 'j4ld')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + 'jD')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + 'jD')
blk_case(['a\tb', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['a日b', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['', 'abcdef', ''], [A, 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['', 'abcdef', ''], [A, 'call cursor(1, 1)'], VBL + '2lj$d')
blk_case(['abc', 'abcdef', 'ab'], [A, 'set sel=exclusive', 'call cursor(1, 1)'], VBL + '2l2j5ld')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5l~', ['echo getline(1, "$")'])
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5lU')
# o and O in block
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5lo')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5lo')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5lO')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5lO')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5loO')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5lOy')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call cursor(1, 1)'], VBL + '2l2j5lOd')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call cursor(1, 1)'], VBL + '2l2j5lOd')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jO')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jO')
blk_case(['abc', 'abcdef', 'ab'], [A, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jo')
blk_case(['abc', 'abcdef', 'ab'], [B, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jo')
blk_case(['abc', 'abcdef', 'ab'], [A, 'set sel=exclusive', 'call cursor(1, 1)'], VBL + '2l2j5lO')


# step 4: block I/A/c/r/p with 'virtualedit' (all and block), including virtual starts and short lines
# block I (insert before the block on every line)
for ve in (A, B):
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j2lI' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j$I' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jI' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lI' + 'XY\\<Esc>')
    blk_case(['a\tb', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lI' + 'X\\<Esc>')
    blk_case(['a日b', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lI' + 'X\\<Esc>')
    blk_case(['', 'abcdef', ''], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lI' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + 'jI' + 'X\\<Esc>')
    # block A (append after the block)
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j2lA' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j$A' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jA' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lA' + 'XY\\<Esc>')
    blk_case(['a\tb', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lA' + 'X\\<Esc>')
    blk_case(['a日b', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lA' + 'X\\<Esc>')
    blk_case(['', 'abcdef', ''], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lA' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + 'jA' + 'X\\<Esc>')
    # block c (change)
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j2lc' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j$c' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jc' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lc' + 'XY\\<Esc>')
    blk_case(['a\tb', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lc' + 'X\\<Esc>')
    blk_case(['a日b', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lc' + 'X\\<Esc>')
    blk_case(['', 'abcdef', ''], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lc' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + 'jc' + 'X\\<Esc>')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j2lc' + 'XY\\<CR>Z\\<Esc>')
    # block r (replace)
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j2lrX')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '4l2j$rX')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call setpos(".", [0, 1, 4, 2])'], VBL + 'jrX')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lrX')
    blk_case(['a\tb', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lrX')
    blk_case(['a日b', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lrX')
    blk_case(['a日b', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lr日')
    blk_case(['', 'abcdef', ''], [ve, 'call cursor(1, 1)'], VBL + '2l2j5lrX')
    blk_case(['abc', 'abcdef', 'ab'], [ve, 'call cursor(1, 1)'], VBL + 'jrX')

# block register put (p/P) from a virtual cursor, and Visual block put over a virtual area
for ve in (A, B):
    # yank a block, then put it elsewhere with coladd
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'echo getregtype("\\"") getregwidth("\\"")'])
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'call setpos(".", [0, 1, 5, 3])', 'call feedkeys("p", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'call setpos(".", [0, 1, 5, 3])', 'call feedkeys("P", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'call setpos(".", [0, 1, 5, 3])', 'call feedkeys("2p", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abc', 'ghijkl', 'mn'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2l2jy", "x")', 'call setpos(".", [0, 1, 4, 2])', 'call feedkeys("p", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abc', 'ghijkl', 'mn'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2l2jy", "x")', 'call setpos(".", [0, 1, 4, 2])', 'call feedkeys("P", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['a\tb', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + 'ly", "x")', 'call setpos(".", [0, 1, 6, 2])', 'call feedkeys("p", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['a\tb', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + 'ly", "x")', 'call setpos(".", [0, 1, 3, 1])', 'call feedkeys("p", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['a日b', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + 'ly", "x")', 'call setpos(".", [0, 1, 4, 1])', 'call feedkeys("p", "x")', 'echo getline(1, "$")', 'echo St()'])
    # Visual block put: delete the selection, then put the saved block
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'call cursor(1, 1)', 'call feedkeys("' + VBL + '4l2j2lp", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abcdef', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2ljy", "x")', 'call cursor(1, 1)', 'call feedkeys("' + VBL + '4l2j2lP", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abc', 'ghijkl', 'mn'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2l2jy", "x")', 'call setpos(".", [0, 1, 5, 2])', 'call feedkeys("' + VBL + 'jp", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['abc', 'ghijkl', 'mn'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + '2l2jy", "x")', 'call setpos(".", [0, 1, 5, 2])', 'call feedkeys("' + VBL + 'jP", "x")', 'echo getline(1, "$")', 'echo St()'])
    add(["call setline(1, ['a\tb', 'ghijkl'])", ve, 'call cursor(1, 1)', 'call feedkeys("' + VBL + 'ly", "x")', 'call setpos(".", [0, 1, 4, 2])', 'call feedkeys("' + VBL + 'jp", "x")', 'echo getline(1, "$")', 'echo St()'])


# step 5: char search, sentences, brackets, searches, marks, gi, Ctrl-A, R, insert Backspace/Enter, screengo
def act_case(lines, setup, keys, extra=()):
    add([f"call setline(1, {json.dumps(lines)})", *setup,
         f'call feedkeys("{keys}", "x")',
         "echo getline(1, '$')", "echo string(getreg('\"'))", "echo St()", *extra])

for ve in ("all", "onemore"):
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "fb")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "Fa")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "ta")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "Ta")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "fb;")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 8l"], "Fa;")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 1l"], "fb,")
    act_case(["abc abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 1l"], "Fa,")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "t\\<Tab>")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "2f\\<Tab>")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>df")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>dt")
    act_case(["a\tb"], [f"set ve={ve}", "call cursor(1,1)"], "dtb")
    act_case(["a\tb"], [f"set ve={ve}", "call cursor(1,1)"], "dt\\<Tab>")
    act_case(["abc def"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])"], "Fb")
    act_case(["a. b. c"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 7, 2])"], ")")
    act_case(["a. b. c"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 7, 2])"], "(")
    act_case(["{ a }", "b"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 6, 2])"], "}")
    act_case(["{ a }", "b"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 6, 2])"], "{")
    act_case(["((a))", "x"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 6, 2])"], "[(")
    act_case(["a", "{", "}"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 2, 1])"], "]]")
    act_case(["a", "{", "}"], [f"set ve={ve}", "call cursor(3,1)"], "[[")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])", "let @/ = 'bc'"], "n")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])", "let @/ = 'bc'"], "N")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])"], "*")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])"], "#")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])", "call feedkeys('/abc\\<CR>', 'x')"], "")
    act_case(["abc abc", "abc"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 8, 2])", "call feedkeys('?bc\\<CR>', 'x')"], "")
    act_case(["abc", "abcdef"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 4, 3])"], "ma", ["call setpos('.', [0, 2, 1, 0])", "normal! `a"])
    act_case(["abc", "abcdef"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 4, 3])"], "ma", ["call setpos('.', [0, 2, 1, 0])", "normal! 'a"])
    act_case(["abc", "abcdef"], [f"set ve={ve}", "call cursor(1,1)", "call setpos('.', [0, 1, 4, 3])"], "", ["call setpos('.', [0, 2, 1, 0])", "normal! G", "normal! ``"])
    act_case(["abc", "abcdef"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 3])", 'call feedkeys("iX\\<Esc>", "x")'], "", ["call setpos('.', [0, 2, 1, 0])", "normal! gi", 'call feedkeys("Y\\<Esc>", "x")'])
    act_case(["abcdef"], ["set ve=all", "call setpos('.', [0, 1, 4, 2])", 'call feedkeys("iX\\<Esc>", "x")'], "", ["call setpos('.', [0, 1, 1, 0])", "normal! gi", 'call feedkeys("Y\\<Esc>", "x")'])
    act_case(["abc 5"], [f"set ve={ve}", "call setpos('.', [0, 1, 6, 2])"], "", ["call feedkeys('\\<C-A>', 'x')"])
    act_case(["abc 5"], [f"set ve={ve}", "call setpos('.', [0, 1, 6, 2])"], "", ["call feedkeys('\\<C-X>', 'x')"])
    act_case(["abc 5"], [f"set ve={ve}", "call setpos('.', [0, 1, 5, 0])"], "", ["call feedkeys('\\<C-A>', 'x')"])
    act_case(["\tabc 5"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "", ["call feedkeys('\\<C-A>', 'x')"])
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "", ["call feedkeys('\\<C-A>', 'x')"])
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "", ["call feedkeys('RX\\<Esc>', 'x')"])
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "", ["call feedkeys('gRX\\<Esc>', 'x')"])
    act_case(["abc"], [f"set ve={ve}", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('grX', 'x')"])
    act_case(["a\tb"], [f"set ve={ve}", "call cursor(1,1)", "normal! 2l"], "", ["call feedkeys('RX\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<BS>\\<BS>X\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<BS>\\<Esc>', 'x')"])
act_case(["abc def"], ["set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('iX\\<Esc>', 'x')"], "", ["call setpos('.', [0, 1, 9, 2])", "call feedkeys('i\\<C-W>Y\\<Esc>', 'x')"])
act_case(["abc def"], ["set ve=all", "call cursor(1,1)", "normal! 5l", "call feedkeys('iX\\<Esc>', 'x')"], "", ["call setpos('.', [0, 1, 9, 2])", "call feedkeys('i\\<C-U>Y\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<Home>X\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<BS>\\<CR>X\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<C-O>lX\\<Esc>', 'x')"])
act_case(["abc"], ["set ve=all", "call cursor(1,1)", "normal! 5l"], "", ["call feedkeys('i\\<C-O>l\\<CR>X\\<Esc>', 'x')"])
act_case(["abc", "abcdef"], ["set ve=all", "set wrap", "call cursor(1,1)", "call setpos('.', [0, 1, 4, 3])"], "gj")
act_case(["abcdef", "abc"], ["set ve=all", "set wrap", "call cursor(1,1)", "normal! $"], "gj")


# step 6: char search Tab with operator, linewise put, ~ past end, wide-char marks, stop_insert with coladd
for ve in ("all", "onemore"):
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>d,")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>d;")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>y,")
    act_case(["\tabc\tdef"], [f"set ve={ve}", "call cursor(1,1)"], "f\\<Tab>c,X\\<Esc>")
    act_case(["abc", "def"], [f"set ve={ve}", "call cursor(1,1)", "call setreg('\"', 'ZZ\\n', 'V')", "call setpos('.', [0, 1, 4, 2])"], "p")
    act_case(["abc", "def"], [f"set ve={ve}", "call cursor(1,1)", "call setreg('\"', 'ZZ\\n', 'V')", "call setpos('.', [0, 1, 4, 2])"], "P")
    act_case(["abc", "def"], [f"set ve={ve}", "call cursor(1,1)", "call setreg('\"', 'ZZ\\n', 'V')", "call setpos('.', [0, 1, 4, 2])"], "gp")
    act_case(["abc", "def"], [f"set ve={ve}", "call cursor(1,1)", "call setreg('\"', 'ZZ\\n', 'V')", "call setpos('.', [0, 1, 4, 2])"], "gP")
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "~")
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "3~")
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "g~l")
    act_case(["abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "gUl")
    act_case(["abc", "def"], [f"set ve={ve}", "call setpos('.', [0, 1, 4, 2])"], "~~")
    act_case(["", "abc"], [f"set ve={ve}", "call setpos('.', [0, 1, 1, 0])"], "~")
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "")
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "l")
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "h")
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "x")
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "ma", ["call setpos('.', [0, 1, 1, 0])", "echo getpos(\"'a\")", "normal! `a"])
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 2, 1])"], "ma", ["call setpos('.', [0, 1, 1, 0])", "normal! 'a"])
    act_case(["a\u65e5b"], [f"set ve={ve}", "call setpos('.', [0, 1, 3, 1])"], "vll")
    act_case(["abcdef"], [f"set ve={ve}", "set tw=4 fo=a", "call setpos('.', [0, 1, 5, 2])"], "", ["call feedkeys('i \\<Esc>', 'x')"])
    act_case(["abcdef"], [f"set ve={ve}", "set tw=4 fo=a", "call setpos('.', [0, 1, 5, 2])"], "", ["call feedkeys('i x\\<Esc>', 'x')"])
    act_case(["abc def"], [f"set ve={ve}", "set tw=6 fo=a", "call setpos('.', [0, 1, 5, 2])"], "", ["call feedkeys('i \\<Esc>', 'x')"])


# step 7: getregion()/getregionpos() with 'virtualedit'
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,1,1,0],[0,1,3,2]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,1,1,0],[0,1,3,2]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,1,1,0],[0,1,3,2], {'eol': 1}))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,1,2,3],[0,2,4,1]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,1,2,3],[0,2,4,1]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,1,2,3],[0,2,4,1], {'type': 'v', 'exclusive': 1}))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,2,1,0],[0,2,5,2]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,2,1,0],[0,2,5,2]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,3,1,0],[0,4,1,3]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,3,1,0],[0,4,1,3]))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregionpos([0,1,1,0],[0,2,3,2], {'type': \"\\x161\"}))"])
add(["set ve=all", "call setline(1, [\"a\tb\", \"a日b\", \"abc\", \"\"])", "echo string(getregion([0,1,1,0],[0,2,3,2], {'type': \"\\x161\"}))"])
add(["set ve=block", "call setline(1, [\"abc\", \"def\"])", "echo string(getregionpos([0,1,1,0],[0,1,4,2]))"])
add(["call setline(1, [\"abc\"])", "set ve=onemore", "echo string(getregion([0,1,1,0],[0,1,4,0]))"])

print('\n"---\n'.join(CASES))
