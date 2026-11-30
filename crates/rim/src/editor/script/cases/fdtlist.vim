set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a','Folded'],['b']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a','Search'],['b','Comment'],['c','']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',['Folded','Search']]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',5]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',1.5]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',{}]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',[]]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',[1,'x']]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a',['Search',{}]]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a','b','c']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "['a']" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[1]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[1]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[1,'x']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[\"\\t\"]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['x\\ty','Folded']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['\\<C-a>b']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[v:folddashes . v:foldstart, 'Folded'], [' ' . (v:foldend - v:foldstart + 1)]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[getline(v:foldstart)]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['é😀'], ['b']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[''],['']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a'], 5]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a'],[]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[\"a\\nb\"]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a','NoSuchGroup']]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a', ['']]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a', [[]]]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[['a', v:null]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[v:null]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[function('type')]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "{}" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "5" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "1.5" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "''" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "v:null" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")

"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "'a' . \"\\n\" . 'b'" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "\"x\\ty\\<C-a>z\"" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "\"\\x7f\\u0085\\u200b\"" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["one","two","three","four","five","six"])
let g:r = []
function! S() abort
  return string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
2,3fold
4,5fold
call add(g:r, S())
try | let &fdt = "[[\"\\x7f\\u0085\\u200b\"]]" | catch | call add(g:r, v:exception) | endtry
call add(g:r, S())
echo join(g:r, "\n")