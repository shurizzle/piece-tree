set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "81,85fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "47,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "73,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "41,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "97,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "75,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "68,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "94,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "59,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "66,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "71,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "74,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "72,76fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "70,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,96fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "59,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "75,77fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,81fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "71,80fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "53,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "41,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "82,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "72,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "75,81fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "98,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "90,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "46,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "72,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "97,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "43,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "58,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "61,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,89fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "42,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "53,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "86,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "50,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "73,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "75,82fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "79,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "32,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "82,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "42,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,89fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "74,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "73,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "91,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "98,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "73,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "65,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "94,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "42,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "55,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "79,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "53,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "31,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "41,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "43,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "98,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "97,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "91,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "64,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "81,81fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "72,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "71,73fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "94,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "71,76fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "44,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "88,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "65,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "61,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "84,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "66,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "71,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "77,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "82,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "79,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "64,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "67,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "73,82fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,87fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "81,87fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,67fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "58,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "81,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "64,67fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "41,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "91,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "66,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,99fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "50,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "79,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "67,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "75,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "79,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "69,77fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "32,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "47,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "64,73fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "88,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "76,78fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "62,67fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "89,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "55,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "69,71fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "36,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "58,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,71fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "88,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "62,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,67fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "50,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "57,66fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "64,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "77,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "44,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "47,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,70fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "55,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "77,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,87fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "43,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "65,77fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "67,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "31,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,84fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "90,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "65,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "77,80fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "64,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "42,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "51,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "45,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "49,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,70fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "82,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "93,96fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "76,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,90fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "82,84fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "43,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "43,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,99fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "47,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "87,95fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "88,89fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "91,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "89,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "64,73fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "65,74fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "91,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,85fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "62,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "80,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "90,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "90,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "34,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "21,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "82,91fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "33,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "93,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "41,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,99fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "67,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "62,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "94,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "89,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "62,65fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "19,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "47,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "41,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "13,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "74,84fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,61fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "60,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "84,96fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "96,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "59,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,34fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "47,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "25,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "100,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,67fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "9,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,99fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "46,53fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "53,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "32,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "93,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,42fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,84fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "94,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "31,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "24,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "38,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "32,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "87,87fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "65,71fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,41fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "75,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,70fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "63,63fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,80fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,80fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "50,57fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "66,77fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "63,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "64,75fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "90,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "96,98fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "53,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "56,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "62,64fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "92,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "99,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "44,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "91,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "77,85fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "91,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "74,82fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "98,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "93,93fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,68fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "44,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "14,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "77,85fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "75,77fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "83,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "50,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "5,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,29fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "34,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,46fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "36,39fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,33fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "16,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "39,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "30,35fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "95,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "58,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "48,54fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "43,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "42,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "44,45fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "52,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "22,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "33,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "86,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "20,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,43fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "22,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "85,88fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "29,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "35,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "26,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "46,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,49fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "62,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,79fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "67,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "67,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "54,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "57,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "29,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "36,36fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "24,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "27,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "37,38fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "39,48fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "55,60fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "40,51fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "53,59fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "37,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "17,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "10,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "21,24fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "15,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z-" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "98,99fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "86,86fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "4,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4\<C-y>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "40,40fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zm" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "86,94fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2L" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "23,27fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,18fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "23,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "30,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "20,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "68,69fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "38,44fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "82,84fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "70,72fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 70G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "62,62fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "48,50fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "54,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "27,32fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,22fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "35,47fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "18,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,25fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,21fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,20fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3H" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=1
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "96,96fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "97,100fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "90,92fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "87,97fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-d>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zt" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-f>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf5j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,19fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "26,37fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "25,26fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! z." | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=3
call setline(1, map(range(1, 31), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "3,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "28,30fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "19,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ox\<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 50G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=2
call setline(1, map(range(1, 101), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "44,55fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "78,83fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "51,58fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "45,52fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,23fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=5
call setline(1, map(range(1, 61), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "49,56fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "31,31fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "16,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-u>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! k" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 35G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3\<C-e>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet nonumber so=0
call setline(1, map(range(1, 41), "\"l\" . v:val"))
let g:r = []
function! S() abort
  return line('.') . '/' . col('.') . ' w' . line('w0') . '-' . line('w$') . ' r' . winline() . ' ' . string(map(range(1, line('$')), 'foldclosed(v:val)')) . ' ' . &foldlevel . &foldenable
endfunction
normal! gg
redraw
try | execute "17,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,17fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "18,28fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-b>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zb" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! yyp" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
