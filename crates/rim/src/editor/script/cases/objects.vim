set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3ib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ca`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3das", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3is", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yiW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2da(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yiw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cib\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3iW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cip\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cip\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yas", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3diW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3is", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yas", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3ip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("viw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3iw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cas\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cip\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3aW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2iB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2caB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("viw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("viB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3as", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2caB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2dib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yiW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ciw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("das", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2iW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3iw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2as", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3diw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2iW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2as", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3at", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cib\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("das", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yi`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yaW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cip\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3aW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cib\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2as", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3ap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dap", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cas\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3i`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cib\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yas", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yiw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3iw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ciB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2aB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("viW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2aw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3diW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("viW", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cib\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yiB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciB\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci`\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3at", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("va{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2ib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca[\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ci"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yi[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2a{", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2yab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2dat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3ab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("da<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3yaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3daB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya<", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di"", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dip", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca<\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca"\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2dab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("diB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yi`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3caW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v3a`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("v2i(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2cas\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vit", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3diw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cit\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("daw", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ya`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cab\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ciw\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ciW\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = [""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vi'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ca'\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("di`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3ca{\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("dib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3di(", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cap\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2dab", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yis", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("cat\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["foo bar  baz","","  qux (a, b) 'q s' <t>x</t>","one. Two three!  Four?","","","last line"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3dib", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da`", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["Sentence one.  Sentence two still","","x"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ya[", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["word"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("vaB", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("ci(\<Esc>", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("3da'", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["a","b","","c","d","","","e"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yas", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["","","a","","b c",""]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("yat", "", "l", "ll", "$", "w", "3l")
"---
set report=1000
let g:L = ["  lead","trail  ","a-b.c d_e","{ x [y] (z) }","\"s t\" `u v`"]
function! T(keys, ...) abort
  call setline(1, g:L)
  call setreg('"', 'old')
  let r = []
  for l in range(1, len(g:L))
    for c in a:000
      execute "normal! " . l . "G0" . c
      try | execute "normal! " . a:keys | catch | call add(r, v:exception) | endtry
      call add(r, l . ':' . string(getline(1,'$')) . line('.') . '/' . col('.') . string(getreg('"')) . getregtype('"') . line("'[") . ',' . col("'[") . line("']") . ',' . col("']") . mode() . line('v') . ',' . col('v'))
      execute "normal! \<Esc>"
      call setline(1, g:L)
    endfor
  endfor
  echo join(r, "\n")
endfunction
call T("2ciw\<Esc>", "", "l", "ll", "$", "w", "3l")
