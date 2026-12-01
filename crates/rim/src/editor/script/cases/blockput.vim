set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['abcdef', 'ghijkl', 'mnopqr', 'stuvwx']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['a	b', 'cd', '', 'efghij', 'kl']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['日本語x', 'abcd', 'é語e', '12']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jjlly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>llly", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>$jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("l\<C-v>jjhy", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3P", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "2gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "gP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "3gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vlP", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "Vp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "V2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jlp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jl2p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjl2gp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "\<C-v>jgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "v$p", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
"---
set report=1000
let g:L = ['ab', 'cdefgh', 'i', 'jklmno', 'pq']
function! T(pre, keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for c in a:000
    call setline(1, g:L)
    execute "normal! gg0" . a:pre
    execute "normal! gg0"
    try | execute "normal! " . c . a:keys | catch | call add(r, v:exception) | endtry
    call add(r, string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode())
    execute "normal! \<Esc>"
  endfor
  echo join(r, "\n")
endfunction
call T("\<C-v>jj$y", "vjlgp", "", "l", "3l", "$", "j", "jll", "G", "Gl", "jjj$")
