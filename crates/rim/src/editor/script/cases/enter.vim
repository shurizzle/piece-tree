set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | execute "normal! \<C-o>\<C-i>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | edit #
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | buffer 1
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | buffer #
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | edit! #
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | bprevious
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | execute "normal! 2\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | 1buffer
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | sbuffer 1
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | execute "normal! ma" | enew | execute "normal! 'a"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | let @a = "x" | execute "normal! gg"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | call setline(1, "n") | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | set shortmess-=F | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | set shortmess+=O | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | silent execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
execute "normal! 5j" | enew | set report=0 | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
file foo | execute "normal! 5j" | enew | edit foo
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
file foo | execute "normal! 5j" | enew | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
file foo | execute "normal! 5j" | enew | edit #
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
file foo | execute "normal! 5j" | enew | set shortmess-=F | edit #
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
file foo | execute "normal! 5j" | enew | set shortmess-=F | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o)
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! \<C-^>\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! 1\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! 2\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! 3\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! 9\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | set nohidden | call setline(1, "x") | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | set nohidden | call setline(1, "x") | execute "normal! 1\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | set nohidden | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | set nohidden | execute "normal! \<C-^>" | echo execute("ls")
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | bunload 1 | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | bunload 1 | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | bunload 1 | set shortmess-=F | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! \<C-^>" | call add(g:o, JL())
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | execute "normal! \<C-^>" | execute "normal! \<C-o>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | file foo | enew | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | file foo | enew | execute "normal! 3\<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | split | execute "normal! \<C-^>"
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5j" | enew | split | call add(g:o, JL(2)) | call add(g:o, JL(1))
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G" | split | enew | execute "normal! 8G" | call add(g:o, JL(2)) | call add(g:o, JL(1)) | call add(g:o, JL(3))
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G" | split | execute "normal! 2G" | call add(g:o, JL(2)) | execute "normal! \<C-w>w2G" | call add(g:o, JL(1)) | call add(g:o, JL(0))
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G" | split | call add(g:o, JL(1, 1)) | call add(g:o, JL(1, 2))
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
"---
set report=1000
call setline(1, map(range(1,12), '"line ".v:val'))
let g:o = []
function! JL(...)
  let l = a:0 ? getjumplist(a:1) : getjumplist()
  return [map(copy(l[0]), '[v:val.lnum, v:val.col, v:val.coladd, v:val.bufnr]'), l[1]]
endfunction
execute "normal! 5G" | split | enew | call add(g:o, JL(1000)) | call add(g:o, JL(1001)) | call add(g:o, JL(1002))
call add(g:o, [bufnr('%'), line('.'), col('.')])
echo string(g:o) . string(JL())
