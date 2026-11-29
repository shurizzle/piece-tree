set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,15d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,8yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,15foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,17foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,6normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,14yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,4foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,16yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,17foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "copy 0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,7>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,16foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,10normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "17,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,11join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,13foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,5foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,5yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "12,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "9,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,14d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,18foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,13d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,9>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "6,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "copy 0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,6foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,18foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,18foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "12,15foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,13s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,9s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,12foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,14normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "13,15s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,11foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,6foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "copy 0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "copy 0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,11>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,9yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,14foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "15,16foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "copy 0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,2foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,11s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,18foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "4,5foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "10,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,16foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "5,13foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "put" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "14,14foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,13foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set nofoldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Ax\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,18foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf4j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 13), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[13579]$/normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "11,17foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! cc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,16foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8s/l/L/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "move +1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! P" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddP" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,18foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "m0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15normal! A!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute ">" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "g/l[0-9]*[2468]$/d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 17), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ddzfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! yyjp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! Vjzd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "foldopen" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 14), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! p" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldenable" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 10), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 11), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7foldclose" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 15), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! gUj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 19), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! 2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 12), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "t." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15foldclose!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15yank" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 16), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfjdd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldminlines=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, map(range(1, 18), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' ' . join(getline(1, '$'), ',') . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . string(map(range(1, line('$')), 'foldclosedend(v:val)')) . string(map(range(1, line('$')), 'foldlevel(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
try | execute "1,14foldopen!" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set foldlevel=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
