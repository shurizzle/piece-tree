set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
3,6fold
6,6fold
5,6fold
normal! zMma
set fdo=percent,search,tag,block,quickfix
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
normal! zMma
set fdo=search
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,7fold
4,4fold
9,9fold
normal! zMma
set fdo=all
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
normal! zMma
set fdo=
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,8fold
6,8fold
normal! zMma
set fdo=percent,tag,quickfix
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
7,9fold
3,5fold
1,4fold
normal! zMma
set fdo=
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,5fold
1,4fold
normal! zMma
set fdo=
try | call feedkeys("6Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
normal! zMma
set fdo=block,hor,jump,quickfix
try | call feedkeys("11G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
1,1fold
5,6fold
normal! zMma
set fdo=quickfix,mark,all
try | call feedkeys("4G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
1,1fold
normal! zMma
set fdo=jump
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,9fold
1,2fold
normal! zMma
set fdo=insert,search,mark,jump,tag
try | call feedkeys("11G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
7,8fold
2,2fold
normal! zMma
set fdo=tag,all,hor,quickfix,undo
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
4,5fold
5,5fold
normal! zMma
set fdo=search,mark
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=
try | call feedkeys("5Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
8,8fold
normal! zMma
set fdo=block,all,search,hor
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
8,8fold
normal! zMma
set fdo=jump,mark,hor
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
3,3fold
normal! zMma
set fdo=search,quickfix,mark,undo
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
normal! zMma
set fdo=hor,insert
try | call feedkeys("3Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
3,5fold
5,5fold
1,1fold
normal! zMma
set fdo=undo,quickfix,mark
try | call feedkeys("2Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,9fold
1,2fold
normal! zMma
set fdo=
try | call feedkeys("3Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
8,10fold
1,2fold
normal! zMma
set fdo=tag,all,search,quickfix,jump
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=hor,quickfix
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
6,6fold
3,3fold
normal! zMma
set fdo=search,mark,undo,all,quickfix
try | call feedkeys("7G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
1,5fold
7,7fold
normal! zMma
set fdo=undo,all
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
4,5fold
normal! zMma
set fdo=tag
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
normal! zMma
set fdo=jump,percent,tag,undo,hor
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
8,8fold
10,10fold
normal! zMma
set fdo=undo,all,tag
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
7,7fold
8,8fold
1,2fold
normal! zMma
set fdo=
try | call feedkeys("2Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
2,2fold
normal! zMma
set fdo=jump
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,3fold
2,6fold
8,8fold
normal! zMma
set fdo=insert,all,undo
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,11fold
normal! zMma
set fdo=hor
try | call feedkeys("5GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,9fold
5,6fold
11,11fold
9,9fold
normal! zMma
set fdo=block
try | call feedkeys("10G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
6,7fold
1,3fold
3,5fold
normal! zMma
set fdo=block,search
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
3,7fold
4,5fold
5,6fold
normal! zMma
set fdo=tag
try | call feedkeys("4Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
7,11fold
7,9fold
8,9fold
normal! zMma
set fdo=
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
6,6fold
1,1fold
5,5fold
normal! zMma
set fdo=quickfix
try | call feedkeys("6Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
1,2fold
normal! zMma
set fdo=tag,jump,search,block
try | call feedkeys("6Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
normal! zMma
set fdo=all,block,tag,hor,percent
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
10,10fold
normal! zMma
set fdo=mark,percent,block,all,undo
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
11,11fold
3,3fold
normal! zMma
set fdo=block,hor
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
7,7fold
3,3fold
normal! zMma
set fdo=all,undo,mark,block,insert
try | call feedkeys("5G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
normal! zMma
set fdo=
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
6,6fold
normal! zMma
set fdo=hor
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
normal! zMma
set fdo=
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
8,8fold
normal! zMma
set fdo=
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
5,6fold
normal! zMma
set fdo=
try | call feedkeys("9G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,5fold
8,8fold
4,4fold
2,3fold
normal! zMma
set fdo=percent,tag,search,undo,all
try | call feedkeys("4Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
7,7fold
6,7fold
1,3fold
normal! zMma
set fdo=insert,tag,jump,undo,block
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,7fold
normal! zMma
set fdo=quickfix,insert,hor,undo,mark
try | call feedkeys("8Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
5,6fold
8,8fold
normal! zMma
set fdo=insert,block,all,percent
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
4,5fold
5,6fold
3,4fold
normal! zMma
set fdo=all,mark
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
1,1fold
7,7fold
8,10fold
normal! zMma
set fdo=mark,all,search,jump
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
normal! zMma
set fdo=block,percent,hor,undo
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=tag,insert,search,jump
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
3,6fold
4,4fold
normal! zMma
set fdo=percent,all,quickfix,tag
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
7,11fold
8,11fold
4,4fold
normal! zMma
set fdo=mark,percent,quickfix,block,search
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
10,10fold
6,8fold
normal! zMma
set fdo=
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
6,6fold
2,5fold
normal! zMma
set fdo=all,insert,hor
try | call feedkeys("7G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=block,hor,quickfix,all,search
try | call feedkeys("7Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
2,4fold
8,8fold
normal! zMma
set fdo=insert,block,undo
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
normal! zMma
set fdo=all,undo
try | call feedkeys("3G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
5,6fold
5,7fold
normal! zMma
set fdo=mark,undo,all
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
9,9fold
11,11fold
normal! zMma
set fdo=search,quickfix,tag,hor
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=jump,block,insert,quickfix
try | call feedkeys("6Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
normal! zMma
set fdo=all,search,percent
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=search,percent,all
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
7,7fold
7,7fold
4,4fold
normal! zMma
set fdo=search,mark
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
9,9fold
normal! zMma
set fdo=
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
5,5fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("5G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
6,7fold
8,8fold
normal! zMma
set fdo=
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
4,8fold
3,3fold
normal! zMma
set fdo=search,all,hor,insert
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=all
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
4,4fold
normal! zMma
set fdo=
try | call feedkeys("5Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=insert
try | call feedkeys("3Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
7,8fold
2,2fold
normal! zMma
set fdo=undo
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
3,6fold
3,3fold
normal! zMma
set fdo=quickfix,search,block,tag,mark
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
4,7fold
1,1fold
4,5fold
normal! zMma
set fdo=block,tag,mark
try | call feedkeys("6Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
1,1fold
normal! zMma
set fdo=mark,percent,quickfix,tag
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=all,hor,jump,mark
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
normal! zMma
set fdo=all
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
2,2fold
normal! zMma
set fdo=undo
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
4,4fold
2,4fold
8,9fold
normal! zMma
set fdo=block,tag,all,hor,undo
try | call feedkeys("4GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
6,7fold
1,1fold
2,2fold
normal! zMma
set fdo=jump,insert,block,tag
try | call feedkeys("7G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,5fold
8,8fold
6,7fold
normal! zMma
set fdo=
try | call feedkeys("4G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=undo,tag
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
2,2fold
10,10fold
5,8fold
normal! zMma
set fdo=mark,jump
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=tag,percent,search,insert
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
1,2fold
7,7fold
normal! zMma
set fdo=block,jump
try | call feedkeys("2G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
9,9fold
7,7fold
1,2fold
normal! zMma
set fdo=undo,jump
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=undo,tag,block,insert,search
try | call feedkeys("2G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,11fold
5,5fold
1,3fold
normal! zMma
set fdo=percent,undo,insert
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
8,8fold
7,7fold
2,2fold
normal! zMma
set fdo=block
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=block,percent,quickfix,search
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
2,6fold
1,5fold
normal! zMma
set fdo=mark,block,hor,percent
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
3,6fold
8,8fold
normal! zMma
set fdo=quickfix,percent,undo,jump
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
5,6fold
9,10fold
9,9fold
normal! zMma
set fdo=undo
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
9,9fold
1,2fold
normal! zMma
set fdo=block,all
try | call feedkeys("4Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
normal! zMma
set fdo=block,jump,hor
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
6,7fold
10,10fold
normal! zMma
set fdo=search,undo
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
8,8fold
4,4fold
6,6fold
normal! zMma
set fdo=hor,jump,tag
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
8,9fold
normal! zMma
set fdo=percent,tag,undo
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
1,4fold
2,2fold
1,1fold
normal! zMma
set fdo=block,quickfix
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
7,8fold
normal! zMma
set fdo=all,insert,tag,block
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
normal! zMma
set fdo=mark,block,hor,all,jump
try | call feedkeys("4Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=search,mark,quickfix
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
8,8fold
7,9fold
2,3fold
normal! zMma
set fdo=mark,block
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
3,3fold
8,8fold
normal! zMma
set fdo=
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=hor,quickfix,tag,mark,all
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
3,3fold
2,4fold
8,8fold
normal! zMma
set fdo=tag,all,percent,insert,block
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
normal! zMma
set fdo=
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
3,3fold
normal! zMma
set fdo=insert,hor
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,10fold
normal! zMma
set fdo=tag,quickfix,jump
try | call feedkeys("10Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,10fold
normal! zMma
set fdo=search,quickfix
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
4,5fold
1,5fold
normal! zMma
set fdo=
try | call feedkeys("6G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
1,1fold
8,8fold
1,1fold
normal! zMma
set fdo=block,insert
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
normal! zMma
set fdo=hor,all,percent,quickfix,search
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
5,6fold
4,4fold
normal! zMma
set fdo=block,mark,search,jump,all
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
1,3fold
normal! zMma
set fdo=mark,undo,quickfix,hor,tag
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
5,7fold
5,5fold
normal! zMma
set fdo=all,quickfix,search
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
9,9fold
3,3fold
normal! zMma
set fdo=quickfix,search,all,tag
try | call feedkeys("10Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
6,6fold
7,7fold
normal! zMma
set fdo=
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
5,6fold
normal! zMma
set fdo=block,mark,insert,jump,tag
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
1,1fold
normal! zMma
set fdo=tag,insert,hor,block
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,8fold
2,2fold
normal! zMma
set fdo=mark
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
5,5fold
normal! zMma
set fdo=insert,percent,tag,search,all
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
2,2fold
normal! zMma
set fdo=insert,hor,percent,block,mark
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
2,2fold
8,9fold
4,6fold
normal! zMma
set fdo=
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
5,5fold
2,3fold
normal! zMma
set fdo=mark,search,all
try | call feedkeys("2G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
6,9fold
7,7fold
8,10fold
normal! zMma
set fdo=block,insert,jump,mark,hor
try | call feedkeys("3Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=hor,jump,undo,insert,tag
try | call feedkeys("4Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
2,4fold
4,8fold
2,3fold
normal! zMma
set fdo=
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
3,3fold
normal! zMma
set fdo=jump,mark,undo
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
3,3fold
1,1fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
5,5fold
2,2fold
normal! zMma
set fdo=undo,insert,hor
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
8,8fold
normal! zMma
set fdo=percent,quickfix,search,mark
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
10,10fold
8,9fold
2,5fold
normal! zMma
set fdo=
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
normal! zMma
set fdo=search,hor
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
1,2fold
normal! zMma
set fdo=
try | call feedkeys("2GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
8,8fold
2,5fold
normal! zMma
set fdo=undo,insert
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
normal! zMma
set fdo=quickfix,undo
try | call feedkeys("3Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,5fold
2,2fold
7,7fold
1,3fold
normal! zMma
set fdo=block,insert,mark
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
5,6fold
7,8fold
8,8fold
normal! zMma
set fdo=tag,mark,insert,hor
try | call feedkeys("4Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
1,1fold
normal! zMma
set fdo=tag,search,undo
try | call feedkeys("5Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,10fold
6,6fold
8,8fold
normal! zMma
set fdo=hor,percent,undo,search,block
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=jump,hor,percent
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
6,8fold
normal! zMma
set fdo=mark,tag
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
8,8fold
normal! zMma
set fdo=insert
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
9,9fold
6,6fold
normal! zMma
set fdo=insert,all,undo,jump
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
3,4fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
normal! zMma
set fdo=all
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
2,2fold
3,5fold
normal! zMma
set fdo=tag,quickfix
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
6,8fold
6,8fold
normal! zMma
set fdo=
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=search
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,7fold
4,4fold
6,7fold
normal! zMma
set fdo=search,quickfix,jump,tag
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
normal! zMma
set fdo=quickfix,block,hor,tag
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
8,8fold
normal! zMma
set fdo=jump,undo
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=undo,quickfix
try | call feedkeys("3Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
10,10fold
8,9fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
3,6fold
8,8fold
9,9fold
normal! zMma
set fdo=search,undo
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
7,7fold
normal! zMma
set fdo=search,quickfix
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
normal! zMma
set fdo=undo,block,hor,percent,jump
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
10,11fold
2,6fold
4,6fold
normal! zMma
set fdo=tag,quickfix
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
7,7fold
9,9fold
normal! zMma
set fdo=mark
try | call feedkeys("9G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
4,6fold
3,3fold
normal! zMma
set fdo=all
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
1,1fold
3,3fold
normal! zMma
set fdo=undo,search,jump
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
11,11fold
11,11fold
normal! zMma
set fdo=
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
4,4fold
normal! zMma
set fdo=hor,insert,percent
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=jump,quickfix,undo,all,tag
try | call feedkeys("3Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,8fold
5,5fold
normal! zMma
set fdo=percent,quickfix,jump
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
5,6fold
normal! zMma
set fdo=block,undo,tag,jump,insert
try | call feedkeys("1Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
normal! zMma
set fdo=percent
try | call feedkeys("8G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
8,8fold
normal! zMma
set fdo=
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
2,3fold
7,7fold
normal! zMma
set fdo=all,undo
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=jump,mark,tag,undo
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,9fold
3,7fold
9,9fold
9,9fold
normal! zMma
set fdo=jump
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
2,4fold
6,6fold
3,3fold
normal! zMma
set fdo=block,all,undo,jump,hor
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=hor,undo,insert
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=block
try | call feedkeys("7G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
11,11fold
normal! zMma
set fdo=search,jump,all,quickfix
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=jump
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
normal! zMma
set fdo=all,quickfix
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
8,11fold
11,11fold
normal! zMma
set fdo=
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
5,5fold
normal! zMma
set fdo=search,hor,block,percent
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=quickfix,insert,undo
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=insert
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
3,4fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
8,8fold
7,7fold
6,6fold
normal! zMma
set fdo=quickfix,mark,percent
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
normal! zMma
set fdo=hor,tag,undo,insert,quickfix
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
3,3fold
1,1fold
normal! zMma
set fdo=percent,mark,undo
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=undo,all,jump,tag
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,5fold
4,4fold
4,5fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
8,8fold
6,7fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=search
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
normal! zMma
set fdo=percent,insert
try | call feedkeys("4Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
8,8fold
normal! zMma
set fdo=block,hor
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
2,3fold
7,7fold
normal! zMma
set fdo=all,jump,tag
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
3,3fold
1,3fold
normal! zMma
set fdo=
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,7fold
4,7fold
normal! zMma
set fdo=hor,all,undo,block
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
normal! zMma
set fdo=block
try | call feedkeys("9Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
1,1fold
8,8fold
normal! zMma
set fdo=all,block,quickfix,undo,hor
try | call feedkeys("9Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
3,7fold
10,10fold
6,7fold
normal! zMma
set fdo=tag,mark,percent
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
5,6fold
4,8fold
normal! zMma
set fdo=percent,undo,search,hor,mark
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
5,6fold
4,6fold
normal! zMma
set fdo=percent
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
3,3fold
1,1fold
8,9fold
normal! zMma
set fdo=
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
7,7fold
8,8fold
normal! zMma
set fdo=insert,all,mark,jump
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
1,1fold
4,4fold
normal! zMma
set fdo=block,all,search,tag
try | call feedkeys("7G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
4,4fold
normal! zMma
set fdo=
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
7,7fold
3,4fold
normal! zMma
set fdo=
try | call feedkeys("5G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
6,7fold
3,5fold
4,4fold
normal! zMma
set fdo=jump,undo
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
9,9fold
normal! zMma
set fdo=mark,tag,all,quickfix
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
1,2fold
9,9fold
4,6fold
normal! zMma
set fdo=block,quickfix
try | call feedkeys("10G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
5,7fold
2,3fold
normal! zMma
set fdo=jump,search,hor
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
5,6fold
normal! zMma
set fdo=block,hor,tag,jump,search
try | call feedkeys("3Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
4,7fold
normal! zMma
set fdo=mark,undo,search
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=quickfix,tag,jump,mark
try | call feedkeys("3G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
normal! zMma
set fdo=search,insert
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
4,6fold
9,9fold
5,5fold
normal! zMma
set fdo=all,percent,block,undo
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
10,10fold
1,1fold
normal! zMma
set fdo=insert,undo
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
6,9fold
normal! zMma
set fdo=
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
9,9fold
8,9fold
normal! zMma
set fdo=
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=mark,block,insert,jump,tag
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,10fold
6,6fold
6,7fold
4,7fold
normal! zMma
set fdo=mark,tag,block
try | call feedkeys("5Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
8,8fold
7,7fold
normal! zMma
set fdo=hor,all,undo
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,10fold
3,5fold
4,5fold
6,7fold
normal! zMma
set fdo=block,insert
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
8,8fold
1,1fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("5G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
6,6fold
normal! zMma
set fdo=all,jump,tag,search
try | call feedkeys("6G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
7,7fold
6,6fold
8,8fold
normal! zMma
set fdo=
try | call feedkeys("7G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=undo,insert,mark
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
1,2fold
normal! zMma
set fdo=
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
3,4fold
8,11fold
normal! zMma
set fdo=percent,mark,jump,block,tag
try | call feedkeys("1GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
5,7fold
normal! zMma
set fdo=quickfix,tag,search
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
normal! zMma
set fdo=block,all,jump
try | call feedkeys("2Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
8,8fold
normal! zMma
set fdo=percent,all,quickfix,search,jump
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
11,11fold
7,9fold
1,3fold
normal! zMma
set fdo=quickfix,all,hor,tag,jump
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
8,8fold
2,2fold
4,6fold
normal! zMma
set fdo=percent,block
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
8,8fold
6,6fold
normal! zMma
set fdo=percent
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
8,8fold
8,8fold
3,7fold
normal! zMma
set fdo=jump,all
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
1,2fold
normal! zMma
set fdo=percent
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
6,6fold
3,4fold
normal! zMma
set fdo=quickfix,hor
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
2,4fold
4,4fold
3,4fold
normal! zMma
set fdo=mark,hor,quickfix,search,undo
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
normal! zMma
set fdo=jump,tag,all
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
8,8fold
normal! zMma
set fdo=search
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,10fold
4,5fold
normal! zMma
set fdo=
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("8G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
5,6fold
normal! zMma
set fdo=all,search,undo
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
8,8fold
6,9fold
normal! zMma
set fdo=percent,all,undo,block,mark
try | call feedkeys("7G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
4,4fold
2,3fold
5,6fold
normal! zMma
set fdo=insert
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
10,10fold
1,2fold
7,8fold
normal! zMma
set fdo=hor,jump,undo,percent
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
9,9fold
2,5fold
3,4fold
normal! zMma
set fdo=mark
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
10,10fold
10,10fold
2,3fold
normal! zMma
set fdo=search,jump,block,percent,tag
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
3,7fold
10,11fold
normal! zMma
set fdo=
try | call feedkeys("3GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
normal! zMma
set fdo=quickfix
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=quickfix,insert,hor,undo
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=tag,jump
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
7,7fold
normal! zMma
set fdo=all,insert,percent,search
try | call feedkeys("1Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
4,4fold
8,9fold
5,5fold
normal! zMma
set fdo=jump,insert
try | call feedkeys("2Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
2,4fold
2,3fold
normal! zMma
set fdo=
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
5,7fold
5,6fold
normal! zMma
set fdo=search
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
3,3fold
2,2fold
normal! zMma
set fdo=all,jump,tag,undo
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
normal! zMma
set fdo=percent,block
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=percent,tag,mark
try | call feedkeys("4Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
6,9fold
9,9fold
2,5fold
normal! zMma
set fdo=mark
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=
try | call feedkeys("8G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
6,6fold
6,7fold
1,1fold
normal! zMma
set fdo=percent,search
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,9fold
1,1fold
9,10fold
normal! zMma
set fdo=quickfix
try | call feedkeys("2G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
3,6fold
10,11fold
normal! zMma
set fdo=block,insert,quickfix,tag
try | call feedkeys("11G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
9,10fold
normal! zMma
set fdo=percent
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=all,block
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
4,4fold
10,10fold
3,5fold
normal! zMma
set fdo=percent
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
2,3fold
1,1fold
11,11fold
normal! zMma
set fdo=block,tag
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
7,9fold
normal! zMma
set fdo=percent,quickfix
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=percent,hor,undo,all
try | call feedkeys("6G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
5,5fold
7,7fold
4,6fold
normal! zMma
set fdo=block,jump,undo,mark,insert
try | call feedkeys("10G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
7,8fold
9,9fold
3,3fold
normal! zMma
set fdo=insert,jump,mark
try | call feedkeys("1Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
9,9fold
6,8fold
7,8fold
normal! zMma
set fdo=mark,percent,search,block,insert
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
9,10fold
normal! zMma
set fdo=percent,search,quickfix
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,6fold
1,1fold
normal! zMma
set fdo=tag
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=percent
try | call feedkeys("1Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
7,7fold
3,3fold
normal! zMma
set fdo=undo,jump,quickfix,all,block
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
6,6fold
5,7fold
1,1fold
normal! zMma
set fdo=jump,percent,mark,block
try | call feedkeys("3G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
7,7fold
normal! zMma
set fdo=tag,insert,search,block,hor
try | call feedkeys("5G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
5,5fold
3,5fold
normal! zMma
set fdo=undo,tag
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
5,7fold
8,8fold
normal! zMma
set fdo=quickfix,undo
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,8fold
3,5fold
1,2fold
6,7fold
normal! zMma
set fdo=tag,all,hor
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
8,8fold
4,6fold
normal! zMma
set fdo=hor,undo,quickfix,insert,percent
try | call feedkeys("6Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
5,8fold
5,5fold
normal! zMma
set fdo=mark,hor,block
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
normal! zMma
set fdo=quickfix,search,block,all
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
3,5fold
normal! zMma
set fdo=search,quickfix,all,percent
try | call feedkeys("8Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
8,10fold
5,7fold
6,7fold
normal! zMma
set fdo=mark,jump
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
2,2fold
10,10fold
1,1fold
normal! zMma
set fdo=block
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,7fold
normal! zMma
set fdo=tag,jump,block,hor
try | call feedkeys("8Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
4,4fold
1,1fold
4,6fold
normal! zMma
set fdo=undo,quickfix,percent
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
5,6fold
7,7fold
7,9fold
normal! zMma
set fdo=insert,quickfix,tag
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=block
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
8,8fold
2,5fold
normal! zMma
set fdo=block,percent
try | call feedkeys("4G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,11fold
6,10fold
8,10fold
normal! zMma
set fdo=undo,jump,insert
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
6,6fold
5,5fold
1,1fold
normal! zMma
set fdo=block,percent
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,8fold
10,10fold
normal! zMma
set fdo=
try | call feedkeys("11GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
5,6fold
8,8fold
7,7fold
normal! zMma
set fdo=all,mark,quickfix
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
11,11fold
normal! zMma
set fdo=insert,block,tag,jump,search
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
9,9fold
normal! zMma
set fdo=jump,tag
try | call feedkeys("9G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,7fold
2,3fold
11,11fold
normal! zMma
set fdo=all,tag,percent,mark
try | call feedkeys("3Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
9,9fold
8,9fold
1,4fold
normal! zMma
set fdo=hor,undo,jump
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
8,8fold
normal! zMma
set fdo=jump,hor
try | call feedkeys("5G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
1,2fold
3,4fold
normal! zMma
set fdo=jump,mark,hor,block
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
9,9fold
normal! zMma
set fdo=jump,undo,insert
try | call feedkeys("1G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
2,2fold
6,8fold
normal! zMma
set fdo=hor,insert,jump,mark,all
try | call feedkeys("6G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
6,7fold
normal! zMma
set fdo=quickfix,block,insert,percent,all
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
5,7fold
5,6fold
normal! zMma
set fdo=jump,tag,insert
try | call feedkeys("3Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=hor,jump
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
4,7fold
5,8fold
normal! zMma
set fdo=search
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
1,2fold
7,7fold
7,7fold
normal! zMma
set fdo=block,percent,hor,tag
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
3,6fold
4,5fold
normal! zMma
set fdo=hor,quickfix,block,tag
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
3,4fold
1,1fold
6,8fold
normal! zMma
set fdo=quickfix,undo,all,mark,insert
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,10fold
normal! zMma
set fdo=percent,tag
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("10Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
2,4fold
8,9fold
5,5fold
normal! zMma
set fdo=search,mark,jump,hor,tag
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=hor,tag,quickfix,all
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
5,6fold
1,3fold
2,3fold
normal! zMma
set fdo=undo,jump,tag
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
7,8fold
4,4fold
normal! zMma
set fdo=undo,quickfix,mark
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
normal! zMma
set fdo=hor,percent,mark,all,tag
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
normal! zMma
set fdo=hor,tag,jump,insert,quickfix
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
6,7fold
normal! zMma
set fdo=undo,block,quickfix
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
8,8fold
normal! zMma
set fdo=hor,all
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
7,8fold
5,5fold
4,5fold
normal! zMma
set fdo=mark,block
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
7,7fold
normal! zMma
set fdo=
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=tag,mark,hor,block,insert
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
9,9fold
normal! zMma
set fdo=
try | call feedkeys("1Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
7,7fold
normal! zMma
set fdo=jump,mark
try | call feedkeys("11Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,3fold
normal! zMma
set fdo=block,undo,jump,tag
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
2,2fold
9,9fold
normal! zMma
set fdo=tag,undo,percent
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
6,6fold
normal! zMma
set fdo=mark,percent,quickfix,block
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
2,2fold
normal! zMma
set fdo=tag,block,quickfix,hor
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=
try | call feedkeys("2Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
7,8fold
5,6fold
3,4fold
normal! zMma
set fdo=hor
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
7,7fold
5,5fold
normal! zMma
set fdo=jump,all,block,tag
try | call feedkeys("8G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
3,3fold
normal! zMma
set fdo=all,jump,block,search
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
3,5fold
6,7fold
normal! zMma
set fdo=jump,tag,hor,search,insert
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
4,4fold
7,8fold
7,9fold
normal! zMma
set fdo=undo,block
try | call feedkeys("7Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
6,7fold
normal! zMma
set fdo=insert,hor,jump,tag
try | call feedkeys("3G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
6,8fold
8,9fold
normal! zMma
set fdo=percent,jump
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
8,10fold
normal! zMma
set fdo=search,hor
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
8,8fold
2,2fold
7,8fold
normal! zMma
set fdo=all,insert
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
5,8fold
3,3fold
6,7fold
normal! zMma
set fdo=hor,percent,jump,quickfix
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
7,7fold
normal! zMma
set fdo=quickfix,tag,undo
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
9,9fold
normal! zMma
set fdo=mark,search,all
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
7,7fold
6,6fold
8,8fold
normal! zMma
set fdo=jump,mark,quickfix,all
try | call feedkeys("9Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
normal! zMma
set fdo=all,jump,mark
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,4fold
normal! zMma
set fdo=mark,tag
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
9,9fold
normal! zMma
set fdo=mark
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
9,9fold
5,6fold
normal! zMma
set fdo=quickfix,hor,search
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
4,4fold
normal! zMma
set fdo=hor,jump,undo,tag
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
3,5fold
3,3fold
normal! zMma
set fdo=percent,undo,tag,hor,all
try | call feedkeys("2G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
normal! zMma
set fdo=mark
try | call feedkeys("5G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=all
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
8,8fold
7,7fold
normal! zMma
set fdo=block,undo,mark
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
1,3fold
normal! zMma
set fdo=hor,undo,mark
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
8,9fold
normal! zMma
set fdo=hor,tag,undo,quickfix,mark
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
9,11fold
3,4fold
normal! zMma
set fdo=
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,3fold
normal! zMma
set fdo=
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
1,1fold
normal! zMma
set fdo=insert,quickfix
try | call feedkeys("2Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
4,4fold
normal! zMma
set fdo=quickfix
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
10,10fold
3,3fold
4,4fold
normal! zMma
set fdo=percent,undo,all,tag
try | call feedkeys("9GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
6,6fold
9,9fold
normal! zMma
set fdo=search,undo,mark
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
2,3fold
normal! zMma
set fdo=all,search,tag,insert,quickfix
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
normal! zMma
set fdo=block,insert,all
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,2fold
normal! zMma
set fdo=undo,quickfix,search,hor
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
4,7fold
3,4fold
4,6fold
normal! zMma
set fdo=undo,block,quickfix
try | call feedkeys("5Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
1,1fold
normal! zMma
set fdo=insert,mark,quickfix
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
10,10fold
8,9fold
normal! zMma
set fdo=quickfix,mark,search
try | call feedkeys("8Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
6,6fold
normal! zMma
set fdo=quickfix,jump,insert,undo,percent
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
9,9fold
normal! zMma
set fdo=jump
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
4,4fold
normal! zMma
set fdo=block,search,undo,tag,mark
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
normal! zMma
set fdo=
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
1,1fold
normal! zMma
set fdo=search,percent,all
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
normal! zMma
set fdo=mark,all,quickfix,hor
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
normal! zMma
set fdo=percent,quickfix,mark
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
3,6fold
6,7fold
normal! zMma
set fdo=
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
normal! zMma
set fdo=quickfix,block
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
5,8fold
5,5fold
4,4fold
normal! zMma
set fdo=quickfix,hor,percent
try | call feedkeys("1GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
8,8fold
8,8fold
7,8fold
normal! zMma
set fdo=undo,insert,percent
try | call feedkeys("7G(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
3,4fold
2,2fold
4,4fold
normal! zMma
set fdo=block,tag,all
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
8,8fold
normal! zMma
set fdo=hor,jump,undo,all
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
normal! zMma
set fdo=
try | call feedkeys("8G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,10fold
8,9fold
6,6fold
normal! zMma
set fdo=percent,undo,quickfix
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
normal! zMma
set fdo=all
try | call feedkeys("4GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
5,5fold
5,5fold
normal! zMma
set fdo=block,hor
try | call feedkeys("6Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
10,10fold
normal! zMma
set fdo=hor
try | call feedkeys("3Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
3,4fold
1,1fold
normal! zMma
set fdo=percent,block,hor,search
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
5,5fold
6,8fold
3,4fold
normal! zMma
set fdo=all,percent
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,9fold
6,6fold
3,4fold
normal! zMma
set fdo=insert,quickfix
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,6fold
3,3fold
1,3fold
4,5fold
normal! zMma
set fdo=
try | call feedkeys("3G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
1,1fold
1,3fold
6,6fold
normal! zMma
set fdo=search,block,hor,quickfix,all
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
2,2fold
5,7fold
10,10fold
normal! zMma
set fdo=
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
7,7fold
6,6fold
normal! zMma
set fdo=all,undo,search,jump
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
8,8fold
7,7fold
3,5fold
normal! zMma
set fdo=all
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
4,7fold
8,8fold
4,4fold
normal! zMma
set fdo=
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=
try | call feedkeys("4Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
4,4fold
normal! zMma
set fdo=percent,search,all,mark
try | call feedkeys("6Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
7,7fold
1,1fold
8,9fold
normal! zMma
set fdo=all,block,search,tag,mark
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,6fold
normal! zMma
set fdo=
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
normal! zMma
set fdo=quickfix
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
2,3fold
3,4fold
normal! zMma
set fdo=
try | call feedkeys("3G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
4,6fold
1,1fold
normal! zMma
set fdo=percent
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
4,4fold
6,6fold
normal! zMma
set fdo=percent
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,9fold
2,2fold
normal! zMma
set fdo=all,percent,search,tag
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=percent,insert,jump
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
normal! zMma
set fdo=
try | call feedkeys("4G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
11,11fold
5,8fold
normal! zMma
set fdo=block,tag
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
10,10fold
3,4fold
normal! zMma
set fdo=insert,percent,tag,mark
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,10fold
6,9fold
10,11fold
normal! zMma
set fdo=all,percent
try | call feedkeys("9Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
1,2fold
6,6fold
5,6fold
normal! zMma
set fdo=search
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
4,4fold
5,6fold
normal! zMma
set fdo=tag,search,block
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
7,8fold
normal! zMma
set fdo=quickfix,jump,mark
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=percent,undo,search,hor,block
try | call feedkeys("11Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
3,4fold
normal! zMma
set fdo=
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,8fold
5,5fold
4,8fold
normal! zMma
set fdo=
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,2fold
7,7fold
1,5fold
normal! zMma
set fdo=jump,hor,block
try | call feedkeys("1Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
normal! zMma
set fdo=block
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
8,8fold
normal! zMma
set fdo=hor,all,insert
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
10,10fold
5,5fold
normal! zMma
set fdo=
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
1,2fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,4fold
5,7fold
4,4fold
normal! zMma
set fdo=insert,jump,mark,search,quickfix
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,7fold
3,6fold
normal! zMma
set fdo=insert,all,quickfix,block
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
3,3fold
1,1fold
normal! zMma
set fdo=tag,jump,mark,hor,percent
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
4,4fold
normal! zMma
set fdo=quickfix,undo,all
try | call feedkeys("4Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,5fold
4,5fold
1,2fold
6,6fold
normal! zMma
set fdo=search,hor
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
6,7fold
6,9fold
5,5fold
normal! zMma
set fdo=undo,tag,insert,hor
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
5,5fold
11,11fold
6,6fold
normal! zMma
set fdo=jump,percent,undo
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
8,8fold
4,6fold
1,5fold
normal! zMma
set fdo=mark,hor
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,10fold
normal! zMma
set fdo=hor,all,percent
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
3,6fold
3,4fold
2,5fold
normal! zMma
set fdo=block
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
11,11fold
7,8fold
7,7fold
normal! zMma
set fdo=
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
11,11fold
5,5fold
normal! zMma
set fdo=mark,undo,tag,quickfix
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
10,11fold
normal! zMma
set fdo=mark
try | call feedkeys("9G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=percent,insert
try | call feedkeys("7Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=percent
try | call feedkeys("1G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,4fold
7,7fold
3,4fold
normal! zMma
set fdo=insert,mark
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
3,3fold
4,5fold
7,7fold
normal! zMma
set fdo=quickfix,percent,search,undo
try | call feedkeys("3Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,10fold
normal! zMma
set fdo=mark
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,6fold
4,4fold
4,7fold
normal! zMma
set fdo=mark,all
try | call feedkeys("5G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
10,11fold
8,9fold
normal! zMma
set fdo=quickfix,hor,mark,search,block
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
7,8fold
11,11fold
normal! zMma
set fdo=block,insert,quickfix,tag,hor
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,3fold
9,9fold
4,5fold
normal! zMma
set fdo=hor,jump,insert,mark,percent
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
4,5fold
1,3fold
9,9fold
normal! zMma
set fdo=percent,insert,undo,mark,block
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=jump,tag
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=quickfix,mark
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
10,10fold
normal! zMma
set fdo=insert,tag,quickfix,undo,mark
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
4,5fold
8,8fold
normal! zMma
set fdo=tag,mark,all
try | call feedkeys("5G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gl", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
normal! zMma
set fdo=hor,block,search,insert
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gu", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
8,9fold
1,1fold
11,11fold
normal! zMma
set fdo=undo,jump,tag,hor,quickfix
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
normal! zMma
set fdo=undo,hor
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
4,4fold
normal! zMma
set fdo=quickfix,percent
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
8,8fold
8,8fold
2,2fold
1,3fold
normal! zMma
set fdo=quickfix,jump,tag,hor,percent
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,3fold
7,10fold
normal! zMma
set fdo=quickfix,insert,mark,jump,search
try | call feedkeys("7G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=insert,jump,percent,tag
try | call feedkeys("9G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8GG", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
normal! zMma
set fdo=percent,insert,hor
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
2,3fold
9,9fold
3,3fold
normal! zMma
set fdo=
try | call feedkeys("1G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
10,10fold
1,1fold
normal! zMma
set fdo=undo,percent,block,hor
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,7fold
2,3fold
normal! zMma
set fdo=hor,block,mark
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("tx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
normal! zMma
set fdo=
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,4fold
4,5fold
10,10fold
8,8fold
normal! zMma
set fdo=jump,mark,insert,hor,all
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,6fold
normal! zMma
set fdo=tag
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,6fold
4,5fold
normal! zMma
set fdo=jump
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2GW", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
7,7fold
normal! zMma
set fdo=search,quickfix
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,6fold
normal! zMma
set fdo=tag,all,mark,jump,hor
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,7fold
5,6fold
8,8fold
8,8fold
normal! zMma
set fdo=insert,hor,undo
try | call feedkeys("9G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gb", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,8fold
normal! zMma
set fdo=undo,block
try | call feedkeys("3G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
6,6fold
3,5fold
4,4fold
normal! zMma
set fdo=jump,tag,all,insert,hor
try | call feedkeys(")", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("w", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,3fold
3,3fold
2,5fold
normal! zMma
set fdo=tag,block,mark
try | call feedkeys("1Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,5fold
normal! zMma
set fdo=mark,all,undo,hor
try | call feedkeys("4G,", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
6,7fold
normal! zMma
set fdo=insert,all,hor,percent
try | call feedkeys("11G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("W", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,7fold
1,1fold
5,7fold
normal! zMma
set fdo=mark,all
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5G0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,5fold
8,8fold
normal! zMma
set fdo=insert,percent,block,undo,hor
try | call feedkeys("9G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
2,4fold
normal! zMma
set fdo=undo,hor
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G)", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("4G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=
try | call feedkeys("2G^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,6fold
7,9fold
normal! zMma
set fdo=
try | call feedkeys("h", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
3,5fold
7,7fold
normal! zMma
set fdo=block,all
try | call feedkeys("j", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gw", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(",", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
5,5fold
7,7fold
normal! zMma
set fdo=block
try | call feedkeys("gg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("3Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gzj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("11Gtx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
3,3fold
normal! zMma
set fdo=all,mark,insert,percent
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2G}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("%", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
2,2fold
5,8fold
8,8fold
1,1fold
normal! zMma
set fdo=mark,all
try | call feedkeys("4G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("'a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
7,8fold
2,2fold
3,7fold
normal! zMma
set fdo=insert
try | call feedkeys("2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("8G;", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("^", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text","last words here"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
normal! zMma
set fdo=
try | call feedkeys("11G2G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("2Gk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("10Gj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
1,1fold
2,3fold
1,1fold
normal! zMma
set fdo=block,search,quickfix,undo,all
try | call feedkeys("}", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("e", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1Ge", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
normal! zMma
set fdo=all,tag,percent,quickfix,block
try | call feedkeys("0", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("G", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("6G3l", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
9,9fold
9,9fold
normal! zMma
set fdo=
try | call feedkeys("ia\<Esc>", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("$", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,4fold
normal! zMma
set fdo=block,all,undo
try | call feedkeys("(", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("k", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("{", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("fx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys(";", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("9Gh", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;","}","end of text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
4,7fold
7,10fold
5,9fold
normal! zMma
set fdo=quickfix,percent
try | call feedkeys("u", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("7Ggg", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("5Gfx", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("x", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("zj", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["if (a) {","  foo(b);","  bar(c, (d));","}","","while (x) {","  y;","  z;"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
5,5fold
3,5fold
8,8fold
normal! zMma
set fdo=hor,undo,search,jump
try | call feedkeys("1Gzk", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("b", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | call feedkeys("1G`a", "xt") | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
