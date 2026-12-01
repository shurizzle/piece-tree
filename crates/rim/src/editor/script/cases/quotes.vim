set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['日本 "é語" `bq` ''s''', 'tr "a"', '"a"  ']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['"one"', ' "two" "three" ', '"""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"oi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"hi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"li\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"a\"a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"oa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"ha\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"la\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'i'i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'oi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'hi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'li'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'a'a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'oa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'ha'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'la'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa'", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`i`i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlli`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhhi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`oi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Vi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`hi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`li`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">i`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUi`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`a`a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("d2a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vlla`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vhha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`oa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("Va`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`ha`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`la`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T(">a`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set report=1000
let g:L = ['x "a b" "c d" y "e"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("gUa`", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=\\\\
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=x
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['say "hi there" ''x'' now', '', '"a" "b" "c"']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['  "lead" tail  ', 'x"y', '"unclosed']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi\"i\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
"---
set qe=^
set report=1000
let g:L = ['a "b\"c" d', '"\\" x', '"" "" ""']
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va\"", "", "l", "ll", "3l", "5l", "8l", "w", "ww", "$", "e", "fb", "t\"")
