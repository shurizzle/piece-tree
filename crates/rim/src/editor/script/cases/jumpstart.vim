set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! \<C-i>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j\<C-o>\<C-i>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j\<C-o>\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j3\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
call cursor(5,3) | execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
call cursor(5,3) | call feedkeys("\<C-o>", "xt")
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
call cursor(5,3) | call feedkeys("\<C-o>", "x")
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
call cursor(5,3) | call feedkeys("\<C-o>\<C-i>", "xt")
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
call cursor(5,3) | echo JL() | execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5jmx\<C-o>`x"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G\<C-o>\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5Gl\<C-o>\<C-i>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 3j\<C-o>" | execute "normal! 2j\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 2jjj\<C-o>" | call add(g:o, JL()) | execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! \<C-o>" | call add(g:o, [line("."), col(".")]) | execute "normal! 2j\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j``"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j''"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
split | execute "normal! 5j\<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | call add(g:o, JL()) | execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL()
  let l = getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! \<C-o>"
call add(g:o, [line('.'), col('.')])
echo string(g:o) . string(JL())
