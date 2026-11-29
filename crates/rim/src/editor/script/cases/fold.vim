set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,16foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,17foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,3foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,2foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,18foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,15foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,18foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "12,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "17,17foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "17,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "12,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,15foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,15foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,13foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,2foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,17foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,18foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 7), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 9), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 8), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
