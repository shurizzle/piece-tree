call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=6 name=b group=g1 buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! gg5J
silent! normal! dip
silent! normal! dj
call SP()
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=5 name=a buffer=1
call SP()
silent! sort n
call SP()
silent! 1,3j
silent! normal! G
call SP()
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! normal! dj
silent! %normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=9 name=b buffer=1
sign place 6 line=2 name=a buffer=1
call SP()
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=12 name=a buffer=1
call SP()
silent! sort
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=6 name=b buffer=1
call SP()
silent! normal! dgg
call SP()
silent! normal! u
silent! exe "normal! ia\<CR>"
silent! normal! xp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=5 name=a buffer=1
call SP()
silent! 1d
call SP()
silent! normal! ddkP
silent! %s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=11 name=a buffer=1
call SP()
silent! %s/^/\r/
call SP()
silent! call append(0, 'top')
call SP()
silent! normal! gg5J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=6 name=a buffer=1
sign place 5 line=8 name=b group=g1 buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
call SP()
silent! g/e/normal! Oy
silent! normal! 3dd
call SP()
silent! normal! 2d3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! normal! gUU
call SP()
silent! normal! gg
call SP()
silent! normal! C!
call SP()
silent! normal! 3J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! normal! D
silent! exe "normal! \<C-v>jjcx"
silent! v/e/d
call SP()
silent! g/e/normal! Oy
silent! normal! vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! normal! I>
silent! g/^$/normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=10 name=a buffer=1
call SP()
silent! %s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=10 name=b buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
call SP()
silent! retab
call SP()
silent! s/e/\r/
call SP()
silent! g/^/s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! 1d
call SP()
silent! normal! I>
silent! g/e/normal! Ax
call SP()
silent! s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=a buffer=1
call SP()
silent! normal! Vjd
silent! d
silent! $d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! 9G
silent! normal! d3w
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=6 name=a buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! D
call SP()
silent! %d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
call SP()
silent! %s/o/\r\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=2 name=a buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! normal! xp
call SP()
silent! g/e/normal! Oy
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=6 name=a buffer=1
sign place 5 line=6 name=a buffer=1
call SP()
silent! undo 0
silent! normal! u
call SP()
silent! normal! Ox
silent! %s/o/\r\r/g
call SP()
silent! normal! ddkP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! normal! 
call SP()
silent! undo 0
silent! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
call SP()
silent! %normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! sort n
call SP()
silent! 1d
silent! normal! 3yyp
call SP()
silent! norm! 3Gdd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=1 name=a buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! normal! xp
call SP()
silent! %s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! %normal! Ax
silent! sort n
silent! normal! ggVGJ
silent! %s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! s/e/X\r/g
silent! normal! jjd
call SP()
silent! normal! >>
call SP()
silent! %normal! Ax
call SP()
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=5 name=b buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! normal! jjd
silent! g/^$/normal! ox
call SP()
silent! %s/o/\r\r/g
call SP()
silent! sort n
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=1 name=a buffer=1
call SP()
silent! normal! u
silent! normal! A!
silent! normal! 3yyp
silent! normal! Sxx
silent! normal! ddkP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
call SP()
silent! normal! dk
silent! normal! gJ
call SP()
silent! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
call SP()
silent! m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=10 name=a buffer=1
call SP()
silent! %s/^/\r/
call SP()
silent! g/^$/d
call SP()
silent! g/e/j
call SP()
silent! normal! dd
call SP()
silent! 2,3d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=8 name=b buffer=1
sign place 6 line=9 name=b group=g1 buffer=1
call SP()
silent! redo
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! $d
silent! call deletebufline(1, 3)
call SP()
silent! normal! 6G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=9 name=a buffer=1
call SP()
silent! normal! 3yyjp
call SP()
silent! normal! ddp
call SP()
silent! normal! 
call SP()
silent! exe "normal! 4|r\<CR>"
silent! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=12 name=b group=g1 buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
silent! call setline(3, 'new')
call SP()
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! s/e/\r/
call SP()
silent! call append('$', 'bot')
call SP()
silent! normal! 3yyjp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=3 name=b buffer=1
call SP()
silent! g/e/j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
silent! normal! 6G
silent! 5,6m1
call SP()
silent! s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
call SP()
silent! d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=7 name=b group=g1 buffer=1
call SP()
silent! call deletebufline(1, 1, '$')
call SP()
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=11 name=b buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! normal! cc
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! normal! dgg
call SP()
silent! normal! ggVGgJ
call SP()
silent! call setline(1, [])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
call SP()
silent! normal! 9G
silent! 3t5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=12 name=a buffer=1
call SP()
silent! s/e/X\r/g
silent! g/^$/d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=9 name=a buffer=1
call SP()
silent! g/e/normal! Oy
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=9 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! 3t5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! dd
silent! normal! Sxx
silent! g/^/s/$/\r/
call SP()
silent! 2,5normal! J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=8 name=b buffer=1
sign place 6 line=10 name=a buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! dj
call SP()
silent! normal! 3yyP
call SP()
silent! 4,6d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=2 name=b buffer=1
call SP()
silent! normal! yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=1 name=b buffer=1
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! normal! vjd
silent! normal! 9G
silent! g/e/s/$/!/
silent! 5,6m1
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! dgg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=4 name=b buffer=1
call SP()
silent! normal! 6G
call SP()
silent! normal! jjc!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=6 name=b group=g1 buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! g/e/s/$/!/
call SP()
silent! 1d
call SP()
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=5 name=b buffer=1
call SP()
silent! normal! Ox
call SP()
silent! exe "normal! 4|r\<CR>"
silent! normal! gg
call SP()
silent! t0
call SP()
silent! normal! gUU
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=10 name=b buffer=1
call SP()
silent! normal! u
silent! retab
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! %normal! Ax
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! undo 0
call SP()
silent! normal! yyp
silent! call deletebufline(1, 1, '$')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
call SP()
silent! call deletebufline(1, 1, '$')
silent! normal! jjd
call SP()
silent! call deletebufline(1, 3)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! 4,6d
call SP()
silent! normal! jjc!
silent! g/e/normal! Ax
call SP()
silent! g/e/m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
call SP()
silent! g/e/s/$/!/
silent! %s/e/\r/
call SP()
silent! %s/e/\r/
call SP()
silent! g/^$/normal! ox
silent! %s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
sign place 6 line=4 name=a buffer=1
call SP()
silent! 4,6d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=6 name=a buffer=1
call SP()
silent! normal! gUU
silent! %d
call SP()
silent! normal! o
call SP()
silent! normal! 2yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=8 name=b buffer=1
call SP()
silent! normal! 3yyjp
call SP()
silent! %d
call SP()
silent! v/e/d
call SP()
silent! normal! d3w
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=12 name=a buffer=1
sign place 5 line=8 name=a buffer=1
sign place 6 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! gUU
silent! 2,5normal! J
call SP()
silent! g/^$/d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! 2yyP
silent! sort!
call SP()
silent! m$
call SP()
silent! normal! 6G
call SP()
silent! exe "normal! 3GddGp"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=3 name=b buffer=1
call SP()
silent! normal! >>
call SP()
silent! normal! dj
call SP()
silent! normal! ggVGJ
silent! normal! dj
call SP()
silent! normal! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
sign place 6 line=5 name=b buffer=1
call SP()
silent! s/e/X\r/g
silent! normal! A!
silent! g/^$/normal! ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=12 name=a buffer=1
call SP()
silent! t.
call SP()
silent! 2,5normal! J
silent! normal! 9G
silent! call setline(3, 'new')
call SP()
silent! norm! 3Gdd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=6 name=b buffer=1
sign place 5 line=10 name=a buffer=1
call SP()
silent! m$
call SP()
silent! normal! dk
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! normal! jjc!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=6 name=a buffer=1
sign place 5 line=2 name=b buffer=1
sign place 6 line=7 name=b buffer=1
call SP()
silent! normal! 3G
silent! sort!
call SP()
silent! normal! dip
silent! d
call SP()
silent! 2,4normal! dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=2 name=a buffer=1
sign place 6 line=5 name=a group=g1 buffer=1
call SP()
silent! 3,5<
call SP()
silent! s/e/\r/
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=2 name=b buffer=1
sign place 6 line=8 name=b buffer=1
call SP()
silent! normal! dgg
call SP()
silent! g/e/t.
silent! exe "normal! r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
sign place 6 line=2 name=a buffer=1
call SP()
silent! normal! 6G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
sign place 6 line=5 name=a group=g1 buffer=1
call SP()
silent! 5,6m1
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=5 name=b buffer=1
sign place 5 line=7 name=a group=g1 buffer=1
sign place 6 line=3 name=a group=g1 buffer=1
call SP()
silent! normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=1 name=a buffer=1
call SP()
silent! normal! Vjd
call SP()
silent! g/e/s/$/!/
call SP()
silent! exe "normal! \<C-v>jjAx"
silent! 1,3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
call SP()
silent! norm! 3Gdd
call SP()
silent! 2,5>
silent! normal! 3yyP
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
call SP()
silent! %s/e/\r/
silent! normal! 2d3j
silent! normal! I>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
call SP()
silent! 5,6m1
call SP()
silent! %s/e/\r/
call SP()
silent! normal! 9G
silent! normal! gJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
sign place 5 line=10 name=b buffer=1
call SP()
silent! undo 0
call SP()
silent! normal! 3G
call SP()
silent! normal! 3yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=4 name=b group=g1 buffer=1
call SP()
silent! normal! d3w
silent! call deletebufline(1, 2, 4)
silent! normal! 
silent! normal! v2jd
call SP()
silent! normal! gg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=7 name=b buffer=1
sign place 4 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! dk
silent! normal! A!
call SP()
silent! g/e/normal! Ax
call SP()
silent! normal! vjd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=7 name=a buffer=1
call SP()
silent! normal! dG
call SP()
silent! call setline(3, 'new')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=4 name=b buffer=1
sign place 6 line=5 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! u
call SP()
silent! 2,4normal! dd
call SP()
silent! normal! 3gJ
call SP()
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=4 name=b buffer=1
call SP()
silent! normal! ddkP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=11 name=a buffer=1
sign place 6 line=10 name=a buffer=1
call SP()
silent! s/e/\r/
call SP()
silent! g/e/m0
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=8 name=a buffer=1
call SP()
silent! g/e/m0
silent! 1,3j
silent! %s/^/\r/
silent! undo 0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! normal! xp
call SP()
silent! normal! Ox
call SP()
silent! normal! 2yyP
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=1 name=b group=g1 buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=4 name=a buffer=1
call SP()
silent! normal! gJ
silent! normal! jjA!
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=4 name=a group=g1 buffer=1
call SP()
silent! %normal! Ax
call SP()
silent! normal! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! normal! 3gJ
silent! exe "normal! \<C-v>jjIx"
silent! 2,5>
call SP()
silent! normal! dj
call SP()
silent! normal! 3J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
call SP()
silent! normal! G
call SP()
silent! normal! G
call SP()
silent! t.
silent! normal! A!
call SP()
silent! normal! d3w
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
call SP()
silent! %s/$/\r/
call SP()
silent! exe "normal! \<C-v>jjcx"
silent! %normal! Ax
silent! %s/o/\r\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
call SP()
silent! exe "normal! r\<CR>"
silent! normal! dd
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! 2,5>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
silent! exe "normal! r\<CR>"
call SP()
silent! redo
silent! call deletebufline(1, 2, 4)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=7 name=b buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! C!
call SP()
silent! normal! 3yyp
call SP()
silent! s/e/X\r/g
silent! normal! >>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=8 name=b buffer=1
sign place 6 line=8 name=a buffer=1
call SP()
silent! g/^$/normal! ddp
silent! 3,5<
silent! g/e/m0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=10 name=b group=g1 buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
call SP()
silent! %s/$/\r/
silent! normal! yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=7 name=b buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=1 name=a buffer=1
sign place 6 line=9 name=a buffer=1
call SP()
silent! normal! 3G
call SP()
silent! normal! ~
call SP()
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
call SP()
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
call SP()
silent! normal! dj
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! 4,6d
silent! normal! 
silent! normal! 9G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
sign place 5 line=2 name=b buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! normal! 2yyP
call SP()
silent! g/^/s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=7 name=a buffer=1
call SP()
silent! normal! 
silent! g/e/m0
silent! normal! 2ox
silent! g/^$/d
silent! normal! v2jd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=7 name=b buffer=1
sign place 4 line=8 name=b buffer=1
call SP()
silent! s/$/\r/
call SP()
silent! exe "normal! \<C-v>jjIx"
silent! normal! v2jd
call SP()
silent! g/^/s/$/\r/
silent! exe "normal! 3GddGp"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! normal! 3G
silent! normal! ddkP
silent! 3t5
silent! normal! 2yyP
silent! %d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
sign place 5 line=1 name=a group=g1 buffer=1
call SP()
silent! g/^$/d
silent! normal! >>
call SP()
silent! redo
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! 3yyjp
call SP()
silent! normal! gg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=5 name=b buffer=1
sign place 6 line=1 name=a buffer=1
call SP()
silent! exe "normal! r\<CR>"
silent! normal! Vjd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=6 name=a buffer=1
call SP()
silent! s/e/X\r/g
call SP()
silent! normal! vjd
silent! normal! 3G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=9 name=a buffer=1
call SP()
silent! exe "normal! \<C-v>jj$Ax"
silent! sort
call SP()
silent! 2m5
call SP()
silent! 1d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
call SP()
silent! g/^$/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=9 name=b group=g1 buffer=1
sign place 5 line=8 name=a group=g1 buffer=1
sign place 6 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! 3yyjp
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! normal! J
silent! g/e/normal! Oy
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=7 name=a buffer=1
call SP()
silent! normal! C!
call SP()
silent! s/e/\r/
silent! normal! ~
call SP()
silent! v/e/d
silent! 2,4normal! dd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
call SP()
silent! normal! dk
call SP()
silent! sort n
call SP()
silent! call append(2, ['x','y'])
call SP()
silent! call setline(3, 'new')
call SP()
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=5 name=b group=g1 buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! g/e/normal! Ax
call SP()
silent! normal! ggVGJ
silent! normal! J
call SP()
silent! g/^$/normal! ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! I>
call SP()
silent! 4,6d
silent! normal! G
call SP()
silent! sort!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
call SP()
silent! normal! ddp
call SP()
silent! normal! 3dd
silent! %s/$/\r/
call SP()
silent! normal! d3w
call SP()
silent! normal! v2jd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=7 name=b buffer=1
call SP()
silent! call append(0, 'top')
call SP()
silent! normal! G
silent! normal! dgg
call SP()
silent! m0
silent! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=4 name=a buffer=1
call SP()
silent! s/$/\r/
call SP()
silent! normal! gg
silent! normal! 2d3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=1 name=b buffer=1
sign place 6 line=1 name=b buffer=1
call SP()
silent! normal! vjd
silent! 3t5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=10 name=b buffer=1
call SP()
silent! normal! G
silent! g/^/s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! 2yyP
silent! normal! ddp
silent! 2,5>
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=8 name=b buffer=1
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=11 name=a group=g1 buffer=1
call SP()
silent! 3,5<
call SP()
silent! normal! jjc!
silent! normal! gJ
call SP()
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! xp
call SP()
silent! normal! 2ox
silent! retab
call SP()
silent! %s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=7 name=a buffer=1
call SP()
silent! g/^/s/$/\r/
silent! normal! C!
call SP()
silent! retab
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
sign place 5 line=11 name=b buffer=1
call SP()
silent! normal! dgg
silent! call append(2, ['x','y'])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
silent! normal! J
silent! normal! Sxx
silent! u
call SP()
silent! normal! 2d3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=5 name=b buffer=1
call SP()
silent! 2,5>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! call append('$', 'bot')
call SP()
silent! normal! 3gJ
call SP()
silent! d
call SP()
silent! normal! 2yyP
silent! exe "normal! 3GddGp"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=9 name=b group=g1 buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
call SP()
silent! g/e/j
silent! normal! Vjd
silent! sort!
call SP()
silent! 2,5normal! J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! g/e/normal! Ax
silent! normal! C!
silent! g/e/j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=3 name=a buffer=1
sign place 6 line=1 name=a group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! g/e/s/$/!/
call SP()
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=8 name=b buffer=1
call SP()
silent! 2,5>
call SP()
silent! normal! gg5J
call SP()
silent! normal! 3J
silent! g/e/m0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
call SP()
silent! call append(2, ['x','y'])
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! call setline(1, [])
call SP()
silent! normal! I>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! %s/o/\r\r/g
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=5 name=a buffer=1
sign place 5 line=8 name=a buffer=1
sign place 6 line=12 name=b group=g1 buffer=1
call SP()
silent! g/^/s/$/\r/
call SP()
silent! normal! xp
silent! $d
call SP()
silent! undo 0
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=1 name=a buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! 3,5<
silent! 2,5normal! J
call SP()
silent! normal! ~
call SP()
silent! normal! C!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=6 name=b group=g1 buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! sort!
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
silent! 2,3d
silent! retab
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
call SP()
silent! normal! gg5J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! normal! ddp
silent! normal! dd
silent! normal! dd
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
call SP()
silent! exe "normal! ia\<CR>"
call SP()
silent! s/e/X\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
call SP()
silent! normal! 2ox
silent! normal! >>
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! normal! u
call SP()
silent! 2,4s/ /\r/g
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
call SP()
silent! normal! dip
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! norm! 3Gdd
silent! g/e/m0
silent! normal! cc
silent! normal! cc
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
call SP()
silent! normal! 3J
silent! call deletebufline(1, 2, 4)
call SP()
silent! exe "normal! \<C-v>jjcx"
silent! m$
call SP()
silent! g/^$/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=6 name=a buffer=1
call SP()
silent! g/e/normal! Ax
call SP()
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
call SP()
silent! s/e/X\r/g
silent! call append(0, 'top')
call SP()
silent! normal! vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
silent! call append('$', 'bot')
silent! %s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=11 name=b buffer=1
call SP()
silent! exe "normal! ia\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! g/e/m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
silent! normal! 2yyP
call SP()
silent! 2,4normal! dd
call SP()
silent! normal! 3G
silent! sort n
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=6 name=a buffer=1
call SP()
silent! normal! u
call SP()
silent! normal! dip
call SP()
silent! 3,5<
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=2 name=b buffer=1
call SP()
silent! 2,5>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=6 name=b group=g1 buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! normal! xp
silent! normal! 3gJ
silent! g/e/normal! Ax
call SP()
silent! g/e/m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=5 name=a buffer=1
call SP()
silent! normal! dip
silent! 2,3d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! normal! gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=7 name=b buffer=1
call SP()
silent! normal! 3yyp
silent! normal! xp
silent! normal! v2jd
silent! call setline(3, 'new')
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! s/^/\r/
call SP()
silent! t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=3 name=a buffer=1
sign place 6 line=7 name=a buffer=1
call SP()
silent! 1d
silent! 3,5<
call SP()
silent! call setline(2, ['a','b','c'])
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=5 name=b buffer=1
sign place 6 line=7 name=a buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
silent! g/e/s/$/!/
call SP()
silent! undo 0
call SP()
silent! %normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! retab
call SP()
silent! normal! G
silent! %d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! sort!
silent! s/e/\r/
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=5 name=a buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
call SP()
silent! 1,3j
call SP()
silent! exe "normal! r\<CR>"
silent! 3t5
silent! normal! ggVGgJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=11 name=a group=g1 buffer=1
call SP()
silent! g/e/normal! Ax
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=6 name=a buffer=1
sign place 6 line=4 name=b buffer=1
call SP()
silent! normal! Sxx
call SP()
silent! g/e/m0
call SP()
silent! 3t5
call SP()
silent! normal! J
call SP()
silent! normal! 2yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! normal! 3dd
silent! call setline(1, [])
call SP()
silent! normal! 3J
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! normal! o
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
call SP()
silent! retab
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=4 name=a buffer=1
call SP()
silent! normal! 6G
call SP()
silent! normal! jjc!
silent! 2,3d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! normal! xp
call SP()
silent! normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! u
call SP()
silent! exe "normal! r\<CR>"
silent! normal! jjA!
call SP()
silent! 1,3j
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=10 name=b buffer=1
call SP()
silent! d
silent! s/^/X/
call SP()
silent! u
call SP()
silent! g/e/s/$/!/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=10 name=b group=g1 buffer=1
call SP()
silent! call append('$', 'bot')
call SP()
silent! %d
silent! normal! d3w
silent! m0
silent! exe "normal! \<C-v>jjIx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
call SP()
silent! retab
silent! 2,4normal! o
call SP()
silent! normal! 3J
silent! normal! 3dd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
call SP()
silent! %normal! Ax
silent! exe "normal! 4|r\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=9 name=a buffer=1
call SP()
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=10 name=a buffer=1
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! 2,4normal! dd
silent! normal! 3dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
call SP()
silent! $d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=9 name=b buffer=1
sign place 6 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! 2ox
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=4 name=a buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! normal! 3gJ
silent! sort
silent! s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! jjc!
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
silent! v/e/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=4 name=a buffer=1
call SP()
silent! normal! ggVGgJ
silent! g/^$/normal! ddp
call SP()
silent! normal! C!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! %d
silent! g/e/j
call SP()
silent! sort
call SP()
silent! %d
call SP()
silent! normal! gg5J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=6 name=b group=g1 buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
sign place 6 line=8 name=a group=g1 buffer=1
call SP()
silent! g/e/normal! Oy
call SP()
silent! normal! jjA!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=3 name=b buffer=1
sign place 6 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! 1,3j
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
call SP()
silent! %s/e/\r/
silent! normal! ddkP
silent! %s/e/\r/
call SP()
silent! undo 0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=5 name=b buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! 2,5>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=2 name=a buffer=1
sign place 6 line=10 name=a buffer=1
call SP()
silent! normal! gg
call SP()
silent! call append(0, 'top')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=8 name=b buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
silent! normal! dG
call SP()
silent! normal! ~
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! normal! gJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
silent! normal! D
silent! normal! dk
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
call SP()
silent! normal! 3J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! normal! dk
silent! normal! 6G
silent! normal! o
call SP()
silent! 5,6m1
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=9 name=b buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! s/$/\r/
call SP()
silent! normal! 3dd
call SP()
silent! normal! Vjd
call SP()
silent! call setline(3, 'new')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=11 name=a buffer=1
call SP()
silent! call append(0, 'top')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
sign place 4 line=8 name=b buffer=1
call SP()
silent! normal! G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
sign place 5 line=5 name=a buffer=1
sign place 6 line=2 name=b group=g1 buffer=1
call SP()
silent! s/^/X/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=11 name=a buffer=1
sign place 6 line=12 name=b group=g1 buffer=1
call SP()
silent! normal! 3J
silent! %s/e/\r/
silent! t.
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! 2ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=5 name=b buffer=1
call SP()
silent! normal! ggVGgJ
silent! s/$/\r/
silent! normal! dgg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
call SP()
silent! g/e/s/$/!/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
sign place 5 line=3 name=b buffer=1
sign place 6 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! 3yyp
call SP()
silent! normal! cc
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=5 name=a buffer=1
call SP()
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=11 name=a buffer=1
call SP()
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=7 name=b buffer=1
call SP()
silent! normal! yyp
silent! normal! I>
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
call SP()
silent! normal! Vjd
silent! exe "normal! d/seven\<CR>"
silent! sort n
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=1 name=b buffer=1
call SP()
silent! normal! C!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=11 name=b buffer=1
call SP()
silent! normal! 2ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
call SP()
silent! g/^/s/$/\r/
call SP()
silent! normal! I>
call SP()
silent! %s/o/\r\r/g
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=6 name=a buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! 2,4normal! o
call SP()
silent! g/^$/d
silent! g/e/normal! Oy
silent! normal! 3dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=11 name=a buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=1 name=a buffer=1
call SP()
silent! normal! gUU
silent! normal! D
silent! normal! 3dd
call SP()
silent! normal! ddkP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
call SP()
silent! 2,5normal! J
silent! g/^$/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
call SP()
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=6 name=a group=g1 buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
call SP()
silent! call append(0, 'top')
call SP()
silent! 2m5
call SP()
silent! d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=8 name=a buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! d
call SP()
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=2 name=b buffer=1
sign place 6 line=5 name=b group=g1 buffer=1
call SP()
silent! normal! 2d3j
silent! normal! gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=2 name=b buffer=1
call SP()
silent! redo
call SP()
silent! undo 0
silent! %s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! normal! A!
call SP()
silent! normal! 6G
call SP()
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! normal! >>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
call SP()
silent! normal! gg5J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=6 name=b buffer=1
sign place 6 line=1 name=b buffer=1
call SP()
silent! normal! jjA!
call SP()
silent! normal! ddkP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=12 name=b buffer=1
call SP()
silent! m$
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b group=g1 buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! normal! vjd
silent! 3,5<
silent! normal! v2jd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=6 name=b buffer=1
call SP()
silent! normal! I>
call SP()
silent! normal! ~
silent! normal! 6G
call SP()
silent! 5,6m1
call SP()
silent! call deletebufline(1, 1, '$')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
call SP()
silent! normal! v2jd
call SP()
silent! norm! 3Gdd
call SP()
silent! sort!
call SP()
silent! normal! dgg
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
sign place 6 line=10 name=a buffer=1
call SP()
silent! normal! 3G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=12 name=a buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! normal! gJ
call SP()
silent! 2,3d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
call SP()
silent! normal! 3gJ
call SP()
silent! g/e/t.
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
call SP()
silent! %s/o/\r\r/g
silent! normal! ggVGJ
call SP()
silent! normal! I>
call SP()
silent! normal! dj
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=10 name=b group=g1 buffer=1
sign place 5 line=3 name=a buffer=1
call SP()
silent! t0
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=4 name=a group=g1 buffer=1
call SP()
silent! s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
call SP()
silent! %s/$/\r/
silent! normal! 3gJ
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=8 name=a buffer=1
call SP()
silent! normal! 3J
call SP()
silent! call setline(3, 'new')
call SP()
silent! call deletebufline(1, 2, 4)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! call deletebufline(1, 3)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=1 name=a buffer=1
sign place 6 line=4 name=a buffer=1
call SP()
silent! normal! dk
call SP()
silent! normal! yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! A!
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=5 name=b buffer=1
sign place 5 line=2 name=b buffer=1
call SP()
silent! normal! dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! retab
call SP()
silent! 2m5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! normal! I>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=10 name=b buffer=1
call SP()
silent! 2,4normal! dd
call SP()
silent! normal! ggVGJ
silent! call append(2, ['x','y'])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=7 name=b group=g1 buffer=1
sign place 4 line=11 name=a buffer=1
call SP()
silent! normal! >>
call SP()
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! 3yyp
call SP()
silent! normal! 2d3j
silent! g/^$/normal! ox
silent! %s/$/\r/
call SP()
silent! normal! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
call SP()
silent! g/e/j
call SP()
silent! 2,5normal! J
call SP()
silent! m0
call SP()
silent! s/e/X\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b group=g1 buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
call SP()
silent! s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=4 name=b buffer=1
call SP()
silent! normal! yyp
silent! exe "normal! r\<CR>"
call SP()
silent! normal! gUU
silent! 2,5>
silent! 2,5>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=5 name=a buffer=1
call SP()
silent! normal! ~
call SP()
silent! normal! o
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=10 name=a group=g1 buffer=1
call SP()
silent! g/e/s/$/!/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! 5,6m1
silent! normal! dap
call SP()
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=7 name=b buffer=1
sign place 6 line=2 name=b group=g1 buffer=1
call SP()
silent! g/e/m0
silent! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=9 name=a buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
call SP()
silent! retab
call SP()
silent! t0
call SP()
silent! normal! ddp
silent! %s/e/\r/
call SP()
silent! g/^/s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
call SP()
silent! undo 0
call SP()
silent! normal! ~
call SP()
silent! normal! 2yyP
call SP()
silent! sort
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=6 name=b group=g1 buffer=1
call SP()
silent! normal! A!
silent! normal! gg5J
silent! sort n
silent! normal! gg5J
call SP()
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=10 name=b buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
silent! exe "normal! \<C-v>jj$Ax"
silent! normal! 3dd
call SP()
silent! normal! jjA!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=11 name=a buffer=1
call SP()
silent! normal! v2jd
call SP()
silent! s/^/\r/
silent! normal! jjc!
silent! normal! yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=2 name=a buffer=1
call SP()
silent! normal! dj
call SP()
silent! call append(0, 'top')
silent! v/e/d
call SP()
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! d3w
call SP()
silent! 2,3d
silent! exe "normal! 4|r\<CR>"
silent! normal! jjc!
call SP()
silent! s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=6 name=b buffer=1
sign place 5 line=1 name=a buffer=1
call SP()
silent! 2,3d
silent! normal! J
call SP()
silent! normal! G
call SP()
silent! normal! C!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! x
silent! %s/^/\r/
call SP()
silent! exe "normal! r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! normal! vjd
silent! call append(2, ['x','y'])
call SP()
silent! g/^$/normal! ddp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
call SP()
silent! normal! gg
call SP()
silent! normal! 
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
call SP()
silent! redo
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
sign place 6 line=11 name=a buffer=1
call SP()
silent! s/^/\r/
call SP()
silent! normal! D
silent! normal! yyp
call SP()
silent! redo
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=1 name=a buffer=1
sign place 6 line=10 name=b buffer=1
call SP()
silent! 2,5>
call SP()
silent! normal! Ox
call SP()
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=1 name=b group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=11 name=a group=g1 buffer=1
sign place 6 line=3 name=a buffer=1
call SP()
silent! normal! Sxx
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! s/^/X/
silent! call setline(3, 'new')
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=7 name=a buffer=1
call SP()
silent! 1d
call SP()
silent! retab
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b group=g1 buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
call SP()
silent! 2,3d
silent! 2m5
call SP()
silent! normal! 3yyp
call SP()
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
call SP()
silent! redo
call SP()
silent! %s/$/\r/
call SP()
silent! normal! dd
call SP()
silent! normal! gg5J
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=6 name=a buffer=1
call SP()
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
sign place 4 line=8 name=a buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! normal! G
silent! 4,6d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
sign place 5 line=2 name=a buffer=1
sign place 6 line=5 name=a buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! sort
call SP()
silent! normal! D
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=11 name=a buffer=1
call SP()
silent! redo
call SP()
silent! normal! x
silent! normal! 2d3j
silent! s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! 3gJ
call SP()
silent! normal! gJ
call SP()
silent! v/e/d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=7 name=a buffer=1
call SP()
silent! normal! 9G
silent! normal! dd
silent! normal! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! dap
silent! exe "normal! d/seven\<CR>"
silent! %s/o/\r\r/g
silent! normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! s/e/\r/
call SP()
silent! normal! ~
silent! g/e/normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=11 name=b buffer=1
sign place 6 line=10 name=a group=g1 buffer=1
call SP()
silent! normal! 3G
call SP()
silent! normal! gg
call SP()
silent! normal! dk
call SP()
silent! normal! o
silent! normal! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
call SP()
silent! exe "normal! r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=2 name=a buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! o
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
silent! normal! yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=4 name=a group=g1 buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! dd
call SP()
silent! exe "normal! r\<CR>"
call SP()
silent! 3,5<
silent! normal! 3yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! cc
call SP()
silent! g/e/m0
call SP()
silent! normal! ddp
silent! exe "normal! d/seven\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=9 name=b group=g1 buffer=1
sign place 5 line=10 name=a buffer=1
sign place 6 line=6 name=b group=g1 buffer=1
call SP()
silent! normal! cc
call SP()
silent! 3t5
silent! normal! cc
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=5 name=b buffer=1
call SP()
silent! normal! ggVGgJ
silent! %s/e/\r/
silent! normal! xp
call SP()
silent! normal! Vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
call SP()
silent! normal! 2d3j
silent! g/e/s/$/!/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=11 name=a buffer=1
call SP()
silent! 3t5
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=5 name=a buffer=1
call SP()
silent! norm! 3Gdd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! 4,6d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! normal! ggVGgJ
silent! normal! 
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=7 name=a buffer=1
call SP()
silent! 2,4normal! o
call SP()
silent! normal! xp
silent! normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
call SP()
silent! normal! I>
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=10 name=a buffer=1
call SP()
silent! normal! v2jd
call SP()
silent! call setline(1, [])
silent! exe "normal! r\<CR>"
call SP()
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
call SP()
silent! exe "normal! 3GddGp"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b group=g1 buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=5 name=b group=g1 buffer=1
sign place 5 line=8 name=b buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! normal! gg5J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! Sxx
silent! normal! 3yyP
call SP()
silent! call setline(2, ['a','b','c'])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=10 name=a buffer=1
call SP()
silent! s/^/X/
silent! $d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=1 name=a buffer=1
call SP()
silent! 2,5>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
sign place 3 line=7 name=b buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! J
call SP()
silent! g/e/s/$/!/
call SP()
silent! call append(0, 'top')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=3 name=b buffer=1
call SP()
silent! normal! 3gJ
call SP()
silent! retab
call SP()
silent! s/$/\r/
silent! normal! yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=12 name=b buffer=1
call SP()
silent! %s/$/\r/
call SP()
silent! normal! Vjd
silent! normal! 6G
call SP()
silent! exe "normal! 3GddGp"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! v/e/d
call SP()
silent! normal! ~
call SP()
silent! normal! Sxx
silent! %s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! gUU
call SP()
silent! normal! 3yyp
call SP()
silent! normal! xp
call SP()
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
call SP()
silent! normal! jjA!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=1 name=a group=g1 buffer=1
sign place 6 line=1 name=b buffer=1
call SP()
silent! m0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
sign place 6 line=8 name=a buffer=1
call SP()
silent! normal! 3J
silent! normal! dgg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
silent! t.
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! 2,5>
silent! g/^$/d
call SP()
silent! normal! G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=11 name=b buffer=1
call SP()
silent! normal! 3gJ
silent! s/^/X/
silent! normal! ggVGJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
call SP()
silent! normal! o
call SP()
silent! normal! ggVGJ
call SP()
silent! m0
call SP()
silent! normal! dgg
silent! normal! yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! normal! >>
call SP()
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=8 name=b group=g1 buffer=1
sign place 6 line=8 name=b buffer=1
call SP()
silent! s/e/X\r/g
silent! 3t5
call SP()
silent! normal! 3yyjp
call SP()
silent! exe "normal! \<C-v>jj$Ax"
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! 3J
silent! u
silent! 2,4normal! dd
call SP()
silent! 2,5normal! J
silent! g/e/s/$/!/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
call SP()
silent! normal! J
call SP()
silent! s/$/\r/
call SP()
silent! 2,3d
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=8 name=b buffer=1
call SP()
silent! 3,5<
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! sort!
silent! u
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! t.
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=11 name=b buffer=1
call SP()
silent! normal! 3J
call SP()
silent! normal! 6G
call SP()
silent! s/e/\r/
call SP()
silent! m$
call SP()
silent! call deletebufline(1, 3)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
call SP()
silent! normal! jjd
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=11 name=b buffer=1
call SP()
silent! retab
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=7 name=a buffer=1
sign place 6 line=11 name=a buffer=1
call SP()
silent! normal! 2ox
silent! call deletebufline(1, 1, '$')
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=3 name=a buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
call SP()
silent! normal! gg
call SP()
silent! normal! >>
silent! 1d
silent! normal! 3dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=4 name=a buffer=1
sign place 6 line=12 name=a buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
silent! normal! dj
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=6 name=b buffer=1
call SP()
silent! t0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=5 name=a buffer=1
call SP()
silent! normal! dj
call SP()
silent! %normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
call SP()
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! g/e/m0
silent! normal! dap
call SP()
silent! g/^$/normal! ox
call SP()
silent! g/e/normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! normal! dap
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! s/^/\r/
call SP()
silent! $d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=6 name=b buffer=1
call SP()
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
call SP()
silent! s/^/\r/
silent! 2m5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=5 name=a buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
call SP()
silent! sort n
call SP()
silent! normal! v2jd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=1 name=a buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
silent! 2,3d
call SP()
silent! g/^$/normal! ddp
silent! call setline(3, 'new')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
call SP()
silent! 1,3j
call SP()
silent! 2,3d
call SP()
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
call SP()
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
call SP()
silent! normal! u
call SP()
silent! g/^$/d
call SP()
silent! 2,4normal! o
silent! normal! yyP
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! x
call SP()
silent! 3t5
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b group=g1 buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=8 name=a buffer=1
call SP()
silent! normal! Ox
silent! sort!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=11 name=a buffer=1
call SP()
silent! normal! ggVGJ
call SP()
silent! normal! Vjd
silent! 2,4s/ /\r/g
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=12 name=b group=g1 buffer=1
sign place 5 line=11 name=b buffer=1
sign place 6 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! >>
silent! exe "normal! \<C-v>jjIx"
silent! normal! 2yyP
call SP()
silent! m$
call SP()
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=8 name=a buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=10 name=b group=g1 buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=2 name=a buffer=1
call SP()
silent! g/^$/d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! gUU
call SP()
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=4 name=a buffer=1
call SP()
silent! 2,5>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! xp
silent! %s/$/\r/
silent! s/^/\r/
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
sign place 6 line=8 name=a group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! 3J
call SP()
silent! 4,6d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! m$
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=8 name=a group=g1 buffer=1
call SP()
silent! %s/^/\r/
call SP()
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
call SP()
silent! g/e/normal! Ax
call SP()
silent! g/^/s/$/\r/
call SP()
silent! normal! dap
call SP()
silent! %s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! >>
silent! v/e/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=7 name=b buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
sign place 5 line=6 name=b buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! s/^/\r/
call SP()
silent! normal! Vjd
silent! normal! 2yyP
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! 3J
call SP()
silent! normal! A!
call SP()
silent! exe "normal! ia\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
call SP()
silent! redo
silent! exe "normal! \<C-v>jjIx"
silent! normal! C!
silent! g/e/normal! Oy
call SP()
silent! $d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! call setline(1, [])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=5 name=a buffer=1
call SP()
silent! g/e/s/$/!/
call SP()
silent! normal! 6G
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! exe "normal! \<C-v>jjIx"
silent! normal! d3w
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! normal! yyP
call SP()
silent! %s/o/\r\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
call SP()
silent! normal! ggVGJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=3 name=b buffer=1
call SP()
silent! normal! jjc!
call SP()
silent! normal! I>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! normal! dgg
silent! normal! dj
call SP()
silent! 2,3d
call SP()
silent! normal! x
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=3 name=b buffer=1
call SP()
silent! normal! A!
silent! 2,5>
call SP()
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=5 name=a buffer=1
call SP()
silent! normal! ggVGJ
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! 2,5>
call SP()
silent! redo
call SP()
silent! s/e/X\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=3 name=a buffer=1
call SP()
silent! normal! gJ
call SP()
silent! call append(0, 'top')
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! 1d
call SP()
silent! redo
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! normal! ~
silent! normal! Ox
silent! normal! ggVGgJ
call SP()
silent! normal! jjA!
call SP()
silent! normal! ~
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=5 name=b group=g1 buffer=1
call SP()
silent! 1d
call SP()
silent! %d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=10 name=a group=g1 buffer=1
call SP()
silent! 3,5<
call SP()
silent! normal! yyp
call SP()
silent! normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=5 name=b buffer=1
call SP()
silent! normal! J
silent! call append(2, ['x','y'])
silent! normal! dG
silent! g/^/s/$/\r/
call SP()
silent! normal! 
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=10 name=a buffer=1
sign place 6 line=2 name=a group=g1 buffer=1
call SP()
silent! t.
call SP()
silent! 2,5normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=8 name=a buffer=1
call SP()
silent! m$
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
sign place 6 line=7 name=a buffer=1
call SP()
silent! m0
call SP()
silent! %d
call SP()
silent! call deletebufline(1, 2, 4)
silent! normal! dk
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
call SP()
silent! normal! jjA!
call SP()
silent! exe "normal! \<C-v>jj$Ax"
silent! %s/o/\r\r/g
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
call SP()
silent! normal! u
silent! normal! G
silent! sort
call SP()
silent! normal! dk
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=2 name=b buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! %s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! normal! dap
call SP()
silent! 5,6m1
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
call SP()
silent! normal! dap
silent! normal! u
call SP()
silent! normal! 3yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=11 name=b buffer=1
call SP()
silent! normal! dj
call SP()
silent! normal! dj
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=6 name=a buffer=1
call SP()
silent! sort
call SP()
silent! normal! jjA!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! g/e/t.
silent! s/e/\r/
call SP()
silent! 2m5
silent! 4,6d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=11 name=a buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=1 name=a buffer=1
call SP()
silent! m0
silent! normal! ggVGJ
silent! normal! D
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! dd
call SP()
silent! s/^/X/
call SP()
silent! s/$/\r/
silent! 2,5>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! normal! dgg
call SP()
silent! normal! G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=10 name=b buffer=1
call SP()
silent! normal! dk
call SP()
silent! normal! d3w
call SP()
silent! 2,4normal! dd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=6 name=b group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=11 name=a buffer=1
sign place 6 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! cc
call SP()
silent! normal! C!
silent! %d
call SP()
silent! 2m5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=8 name=b buffer=1
call SP()
silent! %s/o/\r\r/g
silent! normal! x
silent! 2,4normal! o
call SP()
silent! normal! yyP
call SP()
silent! g/^$/normal! ddp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
silent! normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
sign place 5 line=10 name=a buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! call append(0, 'top')
silent! normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! A!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
sign place 6 line=4 name=b buffer=1
call SP()
silent! normal! ~
silent! t0
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=10 name=b group=g1 buffer=1
call SP()
silent! 4,6d
call SP()
silent! v/e/d
call SP()
silent! 2,5normal! J
call SP()
silent! normal! cc
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=12 name=a buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! 3G
silent! %normal! Ax
silent! g/e/s/$/!/
silent! %s/o/\r\r/g
silent! call setline(2, ['a','b','c'])
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
call SP()
silent! normal! cc
call SP()
silent! normal! A!
silent! exe "normal! r\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
call SP()
silent! norm! 3Gdd
call SP()
silent! $d
call SP()
silent! call deletebufline(1, 3)
call SP()
silent! 2,3d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
sign place 5 line=7 name=b buffer=1
call SP()
silent! call append(0, 'top')
silent! 2,3d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=4 name=a buffer=1
call SP()
silent! normal! 3gJ
call SP()
silent! g/e/normal! Ax
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! m$
silent! normal! G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=10 name=a buffer=1
call SP()
silent! s/e/\r/
call SP()
silent! normal! ggVGJ
call SP()
silent! 4,6d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
sign place 5 line=8 name=b buffer=1
call SP()
silent! normal! cc
call SP()
silent! normal! 9G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
sign place 6 line=1 name=a group=g1 buffer=1
call SP()
silent! call append('$', 'bot')
call SP()
silent! normal! I>
call SP()
silent! m$
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=6 name=b group=g1 buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=9 name=b buffer=1
call SP()
silent! normal! yyP
silent! %normal! Ax
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! normal! Ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=1 name=a buffer=1
call SP()
silent! g/e/t.
call SP()
silent! s/e/\r/
call SP()
silent! 2,3d
silent! g/^$/normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=3 name=b buffer=1
call SP()
silent! normal! 3J
call SP()
silent! 2m5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
call SP()
silent! %s/$/\r/
call SP()
silent! s/e/X\r/g
call SP()
silent! normal! cc
call SP()
silent! normal! gg
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! $d
silent! %s/^/\r/
silent! normal! x
call SP()
silent! normal! yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=1 name=b buffer=1
sign place 6 line=2 name=a group=g1 buffer=1
call SP()
silent! %s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=5 name=a buffer=1
sign place 5 line=4 name=b group=g1 buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! g/^/s/$/\r/
silent! normal! 3yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
sign place 5 line=12 name=b buffer=1
sign place 6 line=3 name=a buffer=1
call SP()
silent! s/$/\r/
call SP()
silent! normal! 
call SP()
silent! normal! 3gJ
silent! normal! 2ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=5 name=b buffer=1
sign place 5 line=3 name=a buffer=1
sign place 6 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=5 name=a buffer=1
sign place 6 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! G
call SP()
silent! normal! ~
call SP()
silent! 4,6d
call SP()
silent! normal! jjA!
call SP()
silent! sort n
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=7 name=a buffer=1
call SP()
silent! normal! cc
call SP()
silent! normal! 3yyp
call SP()
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
call SP()
silent! normal! 3dd
call SP()
silent! normal! yyP
call SP()
silent! 3,5<
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
sign place 5 line=1 name=a buffer=1
call SP()
silent! exe "normal! 3GddGp"
silent! normal! yyp
silent! normal! 3gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! 3dd
silent! call setline(3, 'new')
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=7 name=b buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! dip
silent! 1,3j
silent! sort n
silent! normal! dk
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=11 name=a group=g1 buffer=1
call SP()
silent! sort
silent! s/e/\r/
silent! 2,5>
call SP()
silent! normal! A!
call SP()
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=a group=g1 buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
silent! normal! 2ox
call SP()
silent! g/e/normal! Ax
call SP()
silent! normal! dj
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=5 name=b buffer=1
call SP()
silent! %s/o/\r\r/g
call SP()
silent! call setline(1, [])
call SP()
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=12 name=b group=g1 buffer=1
call SP()
silent! normal! C!
call SP()
silent! normal! A!
silent! call setline(2, ['a','b','c'])
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=9 name=b buffer=1
sign place 6 line=7 name=a buffer=1
call SP()
silent! normal! ddkP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=11 name=b buffer=1
call SP()
silent! t0
silent! 1d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! u
silent! s/e/X\r/g
call SP()
silent! 4,6d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
call SP()
silent! normal! A!
silent! 1d
call SP()
silent! normal! dip
call SP()
silent! normal! G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! normal! C!
call SP()
silent! exe "normal! ia\<CR>"
silent! retab
call SP()
silent! normal! jjA!
call SP()
silent! %d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=11 name=b buffer=1
sign place 5 line=5 name=a buffer=1
call SP()
silent! 2,5normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! normal! Vjd
silent! normal! dj
silent! retab
silent! g/e/t.
call SP()
silent! call setline(1, [])
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=6 name=b buffer=1
call SP()
silent! $d
silent! s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=3 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
call SP()
silent! 2,3d
call SP()
silent! %d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b group=g1 buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! %s/^/\r/
call SP()
silent! normal! jjc!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=2 name=b buffer=1
call SP()
silent! normal! 2yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
sign place 5 line=2 name=a buffer=1
sign place 6 line=6 name=a buffer=1
call SP()
silent! t0
call SP()
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! Vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=5 name=b buffer=1
sign place 6 line=4 name=b buffer=1
call SP()
silent! g/e/t.
call SP()
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=3 name=a buffer=1
sign place 6 line=3 name=a group=g1 buffer=1
call SP()
silent! normal! jjA!
silent! normal! 3dd
call SP()
silent! s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! Sxx
call SP()
silent! %d
call SP()
silent! 5,6m1
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! g/^$/normal! ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=7 name=b buffer=1
sign place 6 line=1 name=a buffer=1
call SP()
silent! call append(0, 'top')
call SP()
silent! normal! 3G
call SP()
silent! normal! Ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! normal! vjd
silent! %s/^/\r/
silent! normal! cc
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! normal! 2yyP
call SP()
silent! normal! gJ
silent! normal! jjc!
silent! exe "normal! \<C-v>jjIx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
sign place 6 line=5 name=b group=g1 buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! vjd
call SP()
silent! normal! C!
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=4 name=a buffer=1
call SP()
silent! normal! 3yyjp
silent! s/^/\r/
call SP()
silent! normal! dj
silent! normal! 
call SP()
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=7 name=b buffer=1
call SP()
silent! normal! J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! u
silent! normal! vjd
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
call SP()
silent! normal! ~
silent! g/e/m0
call SP()
silent! g/e/t.
call SP()
silent! normal! 2d3j
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! m$
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=5 name=b buffer=1
call SP()
silent! normal! jjc!
call SP()
silent! normal! 3yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
sign place 5 line=3 name=b buffer=1
call SP()
silent! normal! gg5J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=4 name=b group=g1 buffer=1
call SP()
silent! 1,3j
call SP()
silent! m0
silent! normal! gUU
silent! normal! 3gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=6 name=b buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! normal! 3G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=10 name=b buffer=1
call SP()
silent! normal! G
silent! 2,5>
silent! exe "normal! \<C-v>jjIx"
silent! 1d
call SP()
silent! 3,5<
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
call SP()
silent! normal! 2ox
call SP()
silent! %s/$/\r/
call SP()
silent! normal! u
call SP()
silent! g/e/normal! Oy
call SP()
silent! normal! dap
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
sign place 6 line=1 name=a group=g1 buffer=1
call SP()
silent! normal! 3gJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
sign place 5 line=4 name=a group=g1 buffer=1
call SP()
silent! s/e/X\r/g
call SP()
silent! sort!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=1 name=b group=g1 buffer=1
sign place 4 line=7 name=b group=g1 buffer=1
sign place 5 line=5 name=b group=g1 buffer=1
call SP()
silent! %s/o/\r\r/g
silent! g/e/m0
call SP()
silent! g/e/t.
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! u
call SP()
silent! normal! 6G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=11 name=b buffer=1
call SP()
silent! normal! v2jd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
call SP()
silent! normal! 3J
silent! normal! 
call SP()
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=4 name=a buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
silent! retab
call SP()
silent! normal! x
silent! t.
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=6 name=b buffer=1
sign place 5 line=1 name=a group=g1 buffer=1
call SP()
silent! normal! 3yyjp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! %normal! Ax
call SP()
silent! g/e/normal! Ax
silent! normal! 2yyP
call SP()
silent! s/e/X\r/g
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=1 name=b buffer=1
call SP()
silent! m$
silent! normal! x
call SP()
silent! 1d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
call SP()
silent! %d
call SP()
silent! 2,4normal! dd
silent! normal! dd
call SP()
silent! normal! jjc!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=12 name=b buffer=1
call SP()
silent! normal! gUU
silent! 1d
call SP()
silent! %s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=1 name=b buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! normal! u
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
sign place 4 line=12 name=b group=g1 buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
call SP()
silent! s/$/\r/
silent! 2,4normal! o
call SP()
silent! normal! gg5J
call SP()
silent! g/e/t.
silent! normal! d3w
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=4 name=a buffer=1
call SP()
silent! normal! 3J
call SP()
silent! normal! 
silent! t.
silent! normal! 2d3j
call SP()
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=1 name=a group=g1 buffer=1
sign place 5 line=3 name=b group=g1 buffer=1
call SP()
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=9 name=b buffer=1
call SP()
silent! sort n
silent! call setline(2, ['a','b','c'])
silent! normal! 2d3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! normal! dk
call SP()
silent! normal! gUU
call SP()
silent! normal! 6G
silent! call setline(1, [])
call SP()
silent! normal! Ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=6 name=a buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
call SP()
silent! m0
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! gg
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=5 name=a buffer=1
call SP()
silent! 5,6m1
silent! 3t5
call SP()
silent! 2,4normal! o
silent! normal! gUU
call SP()
silent! g/^$/normal! ox
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=8 name=a buffer=1
call SP()
silent! normal! x
silent! normal! ddp
call SP()
silent! 2,5>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
call SP()
silent! 1,3j
silent! normal! gg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=11 name=a group=g1 buffer=1
call SP()
silent! sort n
call SP()
silent! call setline(3, 'new')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=8 name=a buffer=1
call SP()
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
sign place 5 line=8 name=b buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! v/e/d
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! normal! ddp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
sign place 6 line=9 name=b buffer=1
call SP()
silent! normal! A!
silent! call deletebufline(1, 1, '$')
call SP()
silent! normal! 6G
call SP()
silent! g/^$/d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! C!
call SP()
silent! normal! 6G
silent! exe "normal! ia\<CR>"
silent! g/^/s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
call SP()
silent! 2,5>
silent! normal! 2yyP
silent! normal! Ox
call SP()
silent! normal! 6G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
call SP()
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
call SP()
silent! 2,3d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
call SP()
silent! 2,3d
call SP()
silent! normal! 2ox
silent! call deletebufline(1, 2, 4)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! gUU
silent! call deletebufline(1, 2, 4)
silent! normal! I>
silent! call setline(2, ['a','b','c'])
silent! normal! 
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=4 name=a group=g1 buffer=1
sign place 5 line=1 name=b buffer=1
call SP()
silent! normal! 3yyp
silent! normal! ddkP
silent! m$
call SP()
silent! 2,5normal! J
call SP()
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! exe "normal! \<C-v>jj$Ax"
silent! normal! dap
call SP()
silent! normal! 3yyP
call SP()
silent! normal! 3gJ
call SP()
silent! normal! 2yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=1 name=a buffer=1
sign place 6 line=12 name=a buffer=1
call SP()
silent! s/e/X\r/g
call SP()
silent! normal! dG
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=9 name=a buffer=1
call SP()
silent! retab
call SP()
silent! normal! 2yyP
call SP()
silent! normal! dj
silent! %s/o/\r\r/g
silent! normal! ddkP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=7 name=b buffer=1
call SP()
silent! 3,5<
silent! normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=3 name=a buffer=1
sign place 4 line=6 name=a group=g1 buffer=1
sign place 5 line=8 name=b buffer=1
call SP()
silent! call deletebufline(1, 1, '$')
silent! normal! 
call SP()
silent! normal! A!
call SP()
silent! normal! 9G
silent! normal! 2d3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! normal! >>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=4 name=a group=g1 buffer=1
call SP()
silent! %s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=1 name=b buffer=1
call SP()
silent! $d
call SP()
silent! exe "normal! ia\<CR>"
call SP()
silent! 1,3j
call SP()
silent! normal! dk
call SP()
silent! %d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=6 name=a buffer=1
call SP()
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=3 name=b buffer=1
call SP()
silent! t0
call SP()
silent! m0
call SP()
silent! 3,5<
call SP()
silent! exe "normal! \<C-v>jj$Ax"
call SP()
silent! normal! gg
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
call SP()
silent! redo
call SP()
silent! 2,5normal! J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
call SP()
silent! %normal! Ax
silent! normal! 
call SP()
silent! normal! I>
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=10 name=b buffer=1
call SP()
silent! normal! dap
silent! normal! Sxx
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
call SP()
silent! normal! x
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! u
silent! normal! 3yyp
silent! normal! x
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
sign place 6 line=10 name=a buffer=1
call SP()
silent! normal! v2jd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=9 name=a buffer=1
call SP()
silent! undo 0
silent! normal! 3yyjp
call SP()
silent! g/^/s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! gJ
call SP()
silent! normal! jjc!
silent! g/e/m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=4 name=a group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
call SP()
silent! s/e/\r/
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! 2,4s/ /\r/g
silent! normal! 
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=2 name=b buffer=1
call SP()
silent! normal! o
silent! normal! I>
call SP()
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! normal! x
silent! 1,3j
silent! normal! ggVGgJ
silent! g/e/m0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=6 name=a group=g1 buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! dj
call SP()
silent! 2,5normal! J
call SP()
silent! normal! vjd
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=12 name=a buffer=1
call SP()
silent! s/^/X/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=11 name=b buffer=1
call SP()
silent! sort!
silent! %s/e/\r/
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=11 name=a buffer=1
call SP()
silent! s/$/\r/
call SP()
silent! normal! 2d3j
call SP()
silent! exe "normal! 3GddGp"
call SP()
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=2 name=b group=g1 buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! m$
call SP()
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! J
silent! g/e/normal! Oy
call SP()
silent! u
call SP()
silent! call append(0, 'top')
silent! normal! x
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=7 name=a buffer=1
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! normal! Vjd
call SP()
silent! g/e/normal! Ax
call SP()
silent! 4,6d
silent! normal! dj
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=7 name=b buffer=1
call SP()
silent! 2,4normal! dd
silent! 2,5normal! J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=7 name=a buffer=1
call SP()
silent! normal! gUU
silent! normal! I>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
silent! normal! yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! m$
silent! normal! ggVGJ
call SP()
silent! normal! ddkP
call SP()
silent! normal! dap
silent! retab
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! D
call SP()
silent! normal! dd
silent! normal! x
call SP()
silent! normal! 3G
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! dk
silent! normal! jjA!
silent! g/^$/normal! ox
silent! call append(2, ['x','y'])
silent! %s/o/\r\r/g
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=1 name=b buffer=1
call SP()
silent! g/e/normal! Ax
silent! g/e/t.
call SP()
silent! redo
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=10 name=b group=g1 buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! redo
call SP()
silent! s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=8 name=b group=g1 buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=5 name=b buffer=1
sign place 6 line=8 name=b buffer=1
call SP()
silent! normal! ggVGJ
call SP()
silent! %s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! A!
call SP()
silent! g/e/t.
silent! s/e/\r/
call SP()
silent! normal! 3yyP
call SP()
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
call SP()
silent! call deletebufline(1, 1, '$')
call SP()
silent! 3t5
silent! normal! ddp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=10 name=a buffer=1
call SP()
silent! normal! ggVGJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=12 name=b buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! normal! gUU
silent! normal! A!
silent! normal! 9G
silent! normal! 9G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
call SP()
silent! 2,4normal! dd
silent! 2,4normal! o
call SP()
silent! 2,5>
call SP()
silent! call append('$', 'bot')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=6 name=b buffer=1
call SP()
silent! normal! gg
silent! s/^/\r/
silent! normal! G
call SP()
silent! g/e/t.
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
sign place 5 line=10 name=a buffer=1
sign place 6 line=8 name=a buffer=1
call SP()
silent! normal! dk
call SP()
silent! 5,6m1
silent! %s/$/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
call SP()
silent! s/$/\r/
silent! 4,6d
call SP()
silent! normal! d3w
call SP()
silent! normal! ddp
silent! call deletebufline(1, 2, 4)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=b buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=4 name=a buffer=1
call SP()
silent! $d
silent! exe "normal! 4|r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
sign place 4 line=7 name=a group=g1 buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! s/^/X/
call SP()
silent! normal! 2d3j
call SP()
silent! call setline(1, [])
call SP()
silent! call deletebufline(1, 3)
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=5 name=b buffer=1
call SP()
silent! 2,3d
silent! normal! gg5J
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! 
silent! normal! yyp
silent! normal! dG
call SP()
silent! normal! jjc!
silent! normal! 3gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=1 name=a buffer=1
sign place 5 line=3 name=b buffer=1
call SP()
silent! 2,5>
call SP()
silent! exe "normal! r\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! normal! d3w
call SP()
silent! exe "normal! ia\<CR>"
call SP()
silent! call setline(3, 'new')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=8 name=a buffer=1
call SP()
silent! call append(0, 'top')
silent! normal! gg
call SP()
silent! 1d
silent! normal! yyP
call SP()
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
call SP()
silent! normal! u
silent! %s/e/\r/
call SP()
silent! g/^$/normal! ddp
call SP()
silent! normal! jjd
call SP()
silent! normal! gUU
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=11 name=a buffer=1
sign place 5 line=12 name=b buffer=1
call SP()
silent! normal! o
call SP()
silent! 1,3j
call SP()
silent! sort!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=4 name=a buffer=1
call SP()
silent! normal! gg5J
call SP()
silent! t.
silent! g/e/j
call SP()
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=11 name=b buffer=1
call SP()
silent! t.
silent! normal! ggVGJ
call SP()
silent! normal! v2jd
call SP()
silent! normal! A!
call SP()
silent! s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
sign place 4 line=11 name=a buffer=1
call SP()
silent! normal! A!
call SP()
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
call SP()
silent! m0
call SP()
silent! exe "normal! ia\<CR>"
call SP()
silent! normal! ~
silent! call deletebufline(1, 2, 4)
call SP()
silent! 3t5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
call SP()
silent! normal! gg5J
silent! 2,5>
call SP()
silent! s/^/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=9 name=a buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=7 name=b buffer=1
call SP()
silent! normal! xp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=3 name=b buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
call SP()
silent! normal! dgg
call SP()
silent! normal! 2ox
call SP()
silent! normal! gg
silent! normal! 3gJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
call SP()
silent! normal! G
call SP()
silent! normal! v2jd
call SP()
silent! normal! 2yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! jjA!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
sign place 5 line=6 name=a group=g1 buffer=1
sign place 6 line=11 name=a buffer=1
call SP()
silent! normal! dd
call SP()
silent! normal! dd
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! normal! xp
silent! normal! yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=1 name=a buffer=1
call SP()
silent! normal! v2jd
call SP()
silent! g/e/m0
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
call SP()
silent! 2,5normal! J
call SP()
silent! normal! 6G
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! exe "normal! r\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=10 name=b buffer=1
call SP()
silent! call deletebufline(1, 1, '$')
call SP()
silent! normal! Sxx
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! C!
call SP()
silent! s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! normal! gUU
call SP()
silent! normal! 6G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=3 name=b buffer=1
call SP()
silent! sort!
call SP()
silent! normal! 3gJ
silent! call deletebufline(1, 1, '$')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=4 name=a buffer=1
sign place 6 line=10 name=a group=g1 buffer=1
call SP()
silent! exe "normal! d/seven\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! normal! dj
call SP()
silent! 4,6d
call SP()
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
call SP()
silent! s/^/X/
call SP()
silent! exe "normal! \<C-v>jjcx"
silent! g/^$/normal! ox
call SP()
silent! normal! ~
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=7 name=b group=g1 buffer=1
sign place 4 line=9 name=b group=g1 buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=9 name=a buffer=1
call SP()
silent! t.
silent! %s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=11 name=b buffer=1
call SP()
silent! 2,3d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
call SP()
silent! g/^$/d
call SP()
silent! s/$/\r/
silent! 3t5
silent! normal! jjA!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! normal! gJ
call SP()
silent! exe "normal! 3GddGp"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=3 name=a buffer=1
call SP()
silent! normal! J
call SP()
silent! call append('$', 'bot')
call SP()
silent! 1,3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=10 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=3 name=a buffer=1
call SP()
silent! normal! Ox
call SP()
silent! exe "normal! r\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=4 name=a buffer=1
call SP()
silent! normal! ddkP
call SP()
silent! g/^/s/$/\r/
call SP()
silent! t0
call SP()
silent! normal! gg
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=4 name=b buffer=1
call SP()
silent! normal! 
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=10 name=b buffer=1
call SP()
silent! normal! ddkP
silent! normal! 3gJ
call SP()
silent! normal! 
call SP()
silent! normal! J
call SP()
silent! normal! 3G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=10 name=b buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=8 name=b buffer=1
call SP()
silent! g/e/normal! Oy
call SP()
silent! normal! 3yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=11 name=b buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=4 name=a buffer=1
sign place 6 line=9 name=b buffer=1
call SP()
silent! g/e/normal! Oy
silent! call deletebufline(1, 2, 4)
silent! normal! 3dd
call SP()
silent! normal! ~
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=8 name=a buffer=1
sign place 6 line=7 name=b buffer=1
call SP()
silent! t.
silent! normal! 3dd
call SP()
silent! m$
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=12 name=a buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! g/e/m0
silent! call append('$', 'bot')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=2 name=b buffer=1
sign place 4 line=3 name=b buffer=1
sign place 5 line=6 name=b buffer=1
call SP()
silent! 2m5
call SP()
silent! t0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=2 name=b buffer=1
sign place 3 line=9 name=b buffer=1
sign place 4 line=12 name=a buffer=1
sign place 5 line=2 name=b group=g1 buffer=1
call SP()
silent! normal! 3yyjp
silent! exe "normal! 4|r\<CR>"
silent! 2,5>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=5 name=b buffer=1
sign place 5 line=8 name=a group=g1 buffer=1
sign place 6 line=3 name=a group=g1 buffer=1
call SP()
silent! normal! Ox
call SP()
silent! exe "normal! r\<CR>"
silent! exe "normal! r\<CR>"
call SP()
silent! exe "normal! \<C-v>jjcx"
silent! call deletebufline(1, 2, 4)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
call SP()
silent! normal! gg5J
silent! 5,6m1
call SP()
silent! s/e/X\r/g
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
sign place 4 line=3 name=a buffer=1
call SP()
silent! normal! 3gJ
silent! g/e/normal! Oy
call SP()
silent! call deletebufline(1, 1, '$')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=10 name=a buffer=1
sign place 6 line=11 name=a group=g1 buffer=1
call SP()
silent! normal! 3dd
call SP()
silent! normal! Ox
silent! m$
call SP()
silent! normal! C!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=8 name=b buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
call SP()
silent! d
silent! s/e/X\r/g
silent! normal! 
call SP()
silent! normal! Vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=4 name=b buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=1 name=b buffer=1
call SP()
silent! 1d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=4 name=b buffer=1
call SP()
silent! normal! yyp
silent! normal! D
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=8 name=a group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=5 name=a group=g1 buffer=1
sign place 6 line=8 name=b group=g1 buffer=1
call SP()
silent! sort n
call SP()
silent! call deletebufline(1, 3)
silent! %s/e/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
call SP()
silent! 1d
call SP()
silent! u
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=9 name=b buffer=1
call SP()
silent! t.
silent! normal! dap
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=7 name=a buffer=1
sign place 5 line=11 name=a buffer=1
sign place 6 line=8 name=a buffer=1
call SP()
silent! normal! C!
call SP()
silent! normal! u
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=4 name=b group=g1 buffer=1
sign place 4 line=3 name=a group=g1 buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
sign place 6 line=9 name=a group=g1 buffer=1
call SP()
silent! normal! 3gJ
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=12 name=a group=g1 buffer=1
call SP()
silent! normal! dk
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=4 name=b buffer=1
call SP()
silent! normal! gUU
call SP()
silent! 3t5
call SP()
silent! sort n
call SP()
silent! call deletebufline(1, 3)
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! x
silent! %s/e/\r/
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=12 name=b group=g1 buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=4 name=b buffer=1
sign place 6 line=2 name=b group=g1 buffer=1
call SP()
silent! exe "normal! ia\<CR>"
call SP()
silent! redo
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=12 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
sign place 5 line=12 name=a buffer=1
sign place 6 line=2 name=a group=g1 buffer=1
call SP()
silent! %s/e/\r/
call SP()
silent! g/e/j
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! normal! 3G
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=6 name=b group=g1 buffer=1
call SP()
silent! normal! dip
silent! s/$/\r/
call SP()
silent! normal! gg
silent! 2,3d
silent! d
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=1 name=b group=g1 buffer=1
call SP()
silent! redo
silent! normal! 3yyp
call SP()
silent! normal! G
call SP()
silent! normal! Sxx
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=12 name=a buffer=1
call SP()
silent! normal! ggVGJ
silent! 3t5
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
call SP()
silent! $d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! normal! >>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=7 name=a buffer=1
sign place 6 line=7 name=a group=g1 buffer=1
call SP()
silent! 2,4normal! dd
silent! normal! 2d3j
call SP()
silent! normal! 3gJ
silent! normal! yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=6 name=b buffer=1
call SP()
silent! normal! 
call SP()
silent! normal! ddp
call SP()
silent! normal! 3yyP
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=9 name=a group=g1 buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=1 name=b group=g1 buffer=1
sign place 5 line=12 name=b buffer=1
sign place 6 line=12 name=a buffer=1
call SP()
silent! 5,6m1
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=6 name=b buffer=1
call SP()
silent! g/e/m0
call SP()
silent! normal! xp
silent! 5,6m1
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=6 name=b buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=9 name=b buffer=1
sign place 6 line=3 name=b buffer=1
call SP()
silent! exe "normal! r\<CR>"
silent! call deletebufline(1, 2, 4)
silent! s/e/\r/
call SP()
silent! normal! dG
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! C!
silent! call setline(2, ['a','b','c'])
call SP()
silent! normal! I>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
call SP()
silent! normal! 6G
silent! normal! 3gJ
call SP()
silent! call setline(3, 'new')
silent! %s/^/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
call SP()
silent! s/^/X/
call SP()
silent! normal! yyP
silent! normal! 3yyjp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=10 name=b buffer=1
call SP()
silent! normal! dj
silent! normal! dap
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b group=g1 buffer=1
sign place 2 line=7 name=b buffer=1
sign place 3 line=1 name=b group=g1 buffer=1
sign place 4 line=2 name=a buffer=1
sign place 5 line=1 name=b group=g1 buffer=1
call SP()
silent! d
silent! normal! J
silent! normal! I>
silent! normal! 2d3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=3 name=b buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=8 name=a buffer=1
sign place 6 line=2 name=a group=g1 buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
silent! d
call SP()
silent! normal! I>
call SP()
silent! g/^$/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=5 name=a buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=5 name=a buffer=1
sign place 5 line=6 name=b buffer=1
sign place 6 line=6 name=b buffer=1
call SP()
silent! v/e/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=3 name=a buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=2 name=b buffer=1
sign place 5 line=3 name=b buffer=1
sign place 6 line=10 name=b buffer=1
call SP()
silent! 5,6m1
call SP()
silent! normal! ddp
silent! norm! 3Gdd
call SP()
silent! normal! yyP
call SP()
silent! normal! 9G
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=3 name=b group=g1 buffer=1
call SP()
silent! g/^/s/$/\r/
call SP()
silent! normal! gJ
call SP()
silent! 2,4normal! o
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=11 name=a group=g1 buffer=1
sign place 4 line=3 name=a buffer=1
sign place 5 line=11 name=b buffer=1
call SP()
silent! %d
silent! v/e/d
call SP()
silent! 2,5>
silent! 2,4normal! dd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=1 name=a group=g1 buffer=1
sign place 3 line=2 name=a group=g1 buffer=1
sign place 4 line=12 name=b group=g1 buffer=1
sign place 5 line=6 name=b buffer=1
call SP()
silent! call setline(1, [])
call SP()
silent! exe "normal! r\<CR>"
call SP()
silent! normal! dk
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=9 name=a group=g1 buffer=1
sign place 4 line=5 name=a group=g1 buffer=1
sign place 5 line=9 name=b buffer=1
call SP()
silent! exe "normal! r\<CR>"
silent! normal! yyP
call SP()
silent! 2,4normal! o
call SP()
silent! $d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=9 name=b group=g1 buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=8 name=b group=g1 buffer=1
call SP()
silent! normal! dgg
call SP()
silent! 3,5<
silent! s/^/X/
call SP()
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=5 name=b buffer=1
sign place 3 line=7 name=a group=g1 buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
sign place 5 line=11 name=a group=g1 buffer=1
call SP()
silent! normal! dk
call SP()
silent! %s/$/\r/
call SP()
silent! g/^$/normal! ddp
silent! normal! jjc!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=11 name=b buffer=1
call SP()
silent! normal! xp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=9 name=a buffer=1
sign place 3 line=10 name=b buffer=1
call SP()
silent! call deletebufline(1, 2, 4)
silent! normal! 3dd
silent! normal! 3yyp
silent! exe "normal! \<C-v>jjAx"
silent! normal! A!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=5 name=a buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=3 name=a buffer=1
call SP()
silent! sort n
call SP()
silent! exe "normal! \<C-v>jj$Ax"
call SP()
silent! normal! vjd
silent! %s/o/\r\r/g
silent! %normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=11 name=b group=g1 buffer=1
sign place 3 line=5 name=a group=g1 buffer=1
sign place 4 line=7 name=b group=g1 buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=1 name=a group=g1 buffer=1
call SP()
silent! normal! 2d3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=8 name=b buffer=1
call SP()
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=b buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=8 name=a group=g1 buffer=1
call SP()
silent! 4,6d
silent! normal! D
call SP()
silent! normal! 3J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a group=g1 buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=6 name=a group=g1 buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=10 name=b buffer=1
call SP()
silent! 2,5normal! J
call SP()
silent! normal! dip
call SP()
silent! g/e/normal! Oy
silent! normal! 6G
silent! g/e/normal! Oy
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! normal! gg
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=b buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=1 name=a group=g1 buffer=1
sign place 4 line=10 name=a buffer=1
call SP()
silent! g/e/j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=4 name=a buffer=1
call SP()
silent! normal! o
silent! 2m5
silent! normal! cc
call SP()
silent! undo 0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=9 name=b group=g1 buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! normal! G
call SP()
silent! sort n
silent! exe "normal! \<C-v>jjcx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a buffer=1
sign place 2 line=7 name=b group=g1 buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=4 name=b group=g1 buffer=1
sign place 5 line=6 name=a buffer=1
sign place 6 line=4 name=b buffer=1
call SP()
silent! normal! dd
call SP()
silent! g/e/t.
call SP()
silent! normal! dG
call SP()
silent! s/^/\r/
call SP()
silent! normal! d3w
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=12 name=a buffer=1
call SP()
silent! exe "normal! 4|r\<CR>"
silent! normal! dap
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b group=g1 buffer=1
sign place 2 line=3 name=b group=g1 buffer=1
sign place 3 line=5 name=a buffer=1
call SP()
silent! normal! 3yyP
call SP()
silent! exe "normal! \<C-v>jjIx"
silent! normal! 
call SP()
silent! %d
call SP()
silent! normal! vjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=2 name=a buffer=1
call SP()
silent! normal! 2d3j
call SP()
silent! normal! Ox
silent! 2,3d
call SP()
silent! normal! 2d3j
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=12 name=a buffer=1
call SP()
silent! retab
silent! normal! J
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=5 name=b buffer=1
sign place 4 line=6 name=b group=g1 buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
sign place 6 line=7 name=b group=g1 buffer=1
call SP()
silent! normal! gg
call SP()
silent! call deletebufline(1, 1, '$')
silent! retab
call SP()
silent! normal! 3yyp
call SP()
silent! %s/$/\r/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=4 name=b buffer=1
call SP()
silent! call deletebufline(1, 3)
silent! exe "normal! 4|r\<CR>"
call SP()
silent! normal! yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=10 name=b buffer=1
call SP()
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=12 name=b buffer=1
sign place 3 line=7 name=b group=g1 buffer=1
call SP()
silent! g/e/normal! Ax
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=b buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! normal! I>
silent! call append(0, 'top')
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=4 name=b group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=11 name=a buffer=1
call SP()
silent! %s/$/\r/
call SP()
silent! normal! 6G
call SP()
silent! normal! D
call SP()
silent! 2,4normal! dd
call SP()
silent! exe "normal! 3GddGp"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a group=g1 buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=3 name=b group=g1 buffer=1
sign place 4 line=3 name=b group=g1 buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! %s/$/\r/
silent! normal! cc
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
silent! normal! 2d3j
silent! normal! jjA!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a group=g1 buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=12 name=a buffer=1
call SP()
silent! 2,5normal! J
call SP()
silent! normal! Sxx
call SP()
silent! normal! x
silent! normal! I>
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=8 name=a buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=12 name=a group=g1 buffer=1
sign place 5 line=5 name=b buffer=1
call SP()
silent! exe "normal! \<C-v>jjcx"
call SP()
silent! sort
silent! s/e/X\r/g
call SP()
silent! normal! ~
silent! 2,4s/ /\r/g
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a buffer=1
sign place 2 line=10 name=b buffer=1
sign place 3 line=1 name=b buffer=1
sign place 4 line=5 name=b group=g1 buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
sign place 6 line=12 name=b buffer=1
call SP()
silent! redo
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=a group=g1 buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=8 name=a buffer=1
call SP()
silent! normal! dk
silent! 1d
call SP()
silent! m$
silent! normal! vjd
silent! g/e/s/$/!/
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a group=g1 buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
call SP()
silent! t0
call SP()
silent! normal! 3yyp
call SP()
silent! normal! jjc!
call SP()
silent! v/e/d
call SP()
silent! g/e/t.
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=11 name=b group=g1 buffer=1
call SP()
silent! normal! C!
silent! m0
call SP()
silent! sort
call SP()
silent! normal! 2d3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! yyp
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=9 name=b buffer=1
call SP()
silent! v/e/d
call SP()
silent! normal! d3w
silent! m0
silent! exe "normal! d/seven\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=10 name=b buffer=1
sign place 4 line=12 name=b buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
sign place 6 line=2 name=b buffer=1
call SP()
silent! normal! yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! ddkP
call SP()
silent! g/e/normal! Ax
call SP()
silent! exe "normal! r\<CR>"
call SP()
silent! 2,4normal! o
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=7 name=a buffer=1
sign place 3 line=10 name=a buffer=1
sign place 4 line=8 name=b buffer=1
sign place 5 line=11 name=b group=g1 buffer=1
call SP()
silent! %s/^/\r/
call SP()
silent! g/^$/d
call SP()
silent! normal! 3J
silent! exe "normal! r\<CR>"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=2 name=a group=g1 buffer=1
sign place 5 line=9 name=b group=g1 buffer=1
call SP()
silent! normal! x
call SP()
silent! g/e/m0
silent! normal! dk
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=12 name=b group=g1 buffer=1
sign place 3 line=4 name=a buffer=1
sign place 4 line=6 name=b buffer=1
sign place 5 line=6 name=a buffer=1
sign place 6 line=12 name=a buffer=1
call SP()
silent! call setline(2, ['a','b','c'])
silent! sort!
silent! normal! dgg
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=8 name=b buffer=1
call SP()
silent! %s/o/\r\r/g
call SP()
silent! normal! A!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b group=g1 buffer=1
sign place 2 line=2 name=b group=g1 buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=9 name=a buffer=1
sign place 5 line=7 name=a group=g1 buffer=1
sign place 6 line=2 name=a group=g1 buffer=1
call SP()
silent! normal! Sxx
call SP()
silent! v/e/d
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a buffer=1
sign place 2 line=10 name=a buffer=1
sign place 3 line=7 name=a buffer=1
sign place 4 line=10 name=a buffer=1
sign place 5 line=2 name=a buffer=1
call SP()
silent! g/e/s/$/!/
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! 3yyP
call SP()
silent! 2,4normal! o
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=7 name=a group=g1 buffer=1
sign place 3 line=6 name=a buffer=1
sign place 4 line=5 name=b group=g1 buffer=1
sign place 5 line=1 name=a group=g1 buffer=1
sign place 6 line=8 name=a buffer=1
call SP()
silent! g/e/normal! Oy
silent! g/e/t.
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=b group=g1 buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=3 name=a buffer=1
call SP()
silent! normal! 
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=a buffer=1
sign place 2 line=4 name=a group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=8 name=a buffer=1
sign place 5 line=9 name=a group=g1 buffer=1
sign place 6 line=4 name=b buffer=1
call SP()
silent! %s/$/\r/
silent! normal! jjA!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=5 name=b group=g1 buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=6 name=b buffer=1
sign place 5 line=2 name=a group=g1 buffer=1
call SP()
silent! 1d
call SP()
silent! 2,4normal! o
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=4 name=b buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=1 name=b buffer=1
sign place 5 line=7 name=b group=g1 buffer=1
call SP()
silent! d
call SP()
silent! call setline(3, 'new')
call SP()
silent! g/^$/normal! ox
call SP()
silent! normal! 2ox
call SP()
silent! normal! v2jd
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=b buffer=1
sign place 2 line=7 name=b buffer=1
call SP()
silent! normal! 3yyp
call SP()
silent! m0
call SP()
silent! 3,5<
call SP()
silent! call append(2, ['x','y'])
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=8 name=a group=g1 buffer=1
sign place 2 line=8 name=b group=g1 buffer=1
sign place 3 line=8 name=a buffer=1
sign place 4 line=8 name=b group=g1 buffer=1
sign place 5 line=11 name=b buffer=1
call SP()
silent! normal! dip
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=11 name=b buffer=1
sign place 2 line=3 name=a group=g1 buffer=1
sign place 3 line=2 name=a buffer=1
sign place 4 line=10 name=a group=g1 buffer=1
call SP()
silent! redo
call SP()
silent! normal! gUU
silent! normal! cc
silent! normal! dd
silent! normal! ggVGgJ
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
sign place 3 line=5 name=b group=g1 buffer=1
sign place 4 line=9 name=b buffer=1
sign place 5 line=3 name=a group=g1 buffer=1
sign place 6 line=6 name=a buffer=1
call SP()
silent! exe "normal! 3GddGp"
silent! g/^$/normal! ox
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=b buffer=1
sign place 2 line=6 name=a buffer=1
sign place 3 line=1 name=a buffer=1
sign place 4 line=12 name=b buffer=1
call SP()
silent! exe "normal! ia\<CR>"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a group=g1 buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=1 name=b buffer=1
call SP()
silent! normal! gJ
call SP()
silent! normal! ddp
silent! 3t5
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=10 name=a buffer=1
sign place 2 line=2 name=a buffer=1
call SP()
silent! s/e/\r/
silent! call setline(3, 'new')
silent! sort
silent! normal! D
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=a buffer=1
sign place 2 line=9 name=b buffer=1
sign place 3 line=8 name=a group=g1 buffer=1
sign place 4 line=7 name=b buffer=1
sign place 5 line=12 name=b buffer=1
sign place 6 line=8 name=b group=g1 buffer=1
call SP()
silent! 1,3j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=6 name=b buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=8 name=b buffer=1
sign place 4 line=4 name=a buffer=1
sign place 5 line=12 name=b buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! exe "normal! \<C-v>jjAx"
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=6 name=b buffer=1
call SP()
silent! normal! 3yyP
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=12 name=b buffer=1
sign place 2 line=11 name=a group=g1 buffer=1
sign place 3 line=10 name=b group=g1 buffer=1
call SP()
silent! normal! jjd
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=11 name=b buffer=1
sign place 4 line=4 name=b buffer=1
sign place 5 line=10 name=b buffer=1
sign place 6 line=11 name=a group=g1 buffer=1
call SP()
silent! normal! cc
silent! call append(2, ['x','y'])
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=7 name=a buffer=1
sign place 2 line=1 name=b buffer=1
sign place 3 line=11 name=a buffer=1
sign place 4 line=11 name=b group=g1 buffer=1
sign place 5 line=9 name=b buffer=1
call SP()
silent! normal! I>
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a buffer=1
sign place 2 line=2 name=a group=g1 buffer=1
sign place 3 line=12 name=b buffer=1
sign place 4 line=9 name=a group=g1 buffer=1
sign place 5 line=9 name=a buffer=1
sign place 6 line=11 name=b buffer=1
call SP()
silent! v/e/d
silent! m0
call SP()
silent! exe "normal! 4|r\<CR>"
call SP()
silent! exe "normal! \<C-v>jjIx"
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=11 name=a buffer=1
sign place 3 line=12 name=a group=g1 buffer=1
sign place 4 line=2 name=b group=g1 buffer=1
sign place 5 line=7 name=a group=g1 buffer=1
sign place 6 line=1 name=b buffer=1
call SP()
silent! g/e/s/$/!/
silent! undo 0
silent! g/e/j
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=2 name=b buffer=1
sign place 2 line=6 name=a buffer=1
call SP()
silent! normal! jjA!
call SP()
silent! %s/^/\r/
silent! 3,5<
call SP()
silent! normal! jjc!
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=a group=g1 buffer=1
sign place 2 line=4 name=a buffer=1
sign place 3 line=6 name=a buffer=1
call SP()
silent! g/^/s/$/\r/
call SP()
silent! 2,3d
call SP()
silent! normal! jjd
call SP()
silent! normal! A!
call SP()
silent! normal! 3yyp
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=9 name=a group=g1 buffer=1
sign place 2 line=10 name=a group=g1 buffer=1
call SP()
silent! normal! ggVGgJ
call SP()
silent! s/e/\r/
call SP()
silent! normal! 3yyP
call SP()
silent! normal! C!
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=4 name=b buffer=1
sign place 2 line=1 name=a buffer=1
sign place 3 line=10 name=b buffer=1
call SP()
silent! g/e/m0
call SP()
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=1 name=a group=g1 buffer=1
sign place 2 line=6 name=b buffer=1
sign place 3 line=12 name=a buffer=1
sign place 4 line=10 name=a buffer=1
call SP()
silent! 2,4s/ /\r/g
call SP()
silent! t0
call SP()
silent! s/e/X\r/g
silent! call append(0, 'top')
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=5 name=a group=g1 buffer=1
sign place 2 line=8 name=a buffer=1
call SP()
silent! call deletebufline(1, 3)
silent! normal! ddkP
call SP()
silent! normal! 3yyjp
call SP()
silent! undo 0
call SP()
"---
call writefile(['one', '', 'three x', 'four', '', 'six  y', 'seven', 'eight', 'nine', '', 'eleven', 'twelve'], 'f.zzz')
call writefile(['g1', 'g2', 'g3'], 'g.zzz')
edit f.zzz
set report=1000
set nostartofline
sign define a text=A
sign define b text=B
function! SP() abort
  echo map(sign_getplaced(1)[0].signs, {_, s -> [s.lnum, s.id, s.group, s.name]}) line('$') line('.')
endfunction
sign place 1 line=3 name=a buffer=1
sign place 2 line=2 name=b buffer=1
call SP()
silent! sort!
call SP()
silent! normal! yyp
call SP()
call SP()
