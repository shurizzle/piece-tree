call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a c
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-c
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks b-d
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks ac x
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks A
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks A-B
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks 0
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks 0-9
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks A-Z
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-z
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks abcd
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks   a  b  
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks :
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a:b
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks c-a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-C
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-1
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks A-a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks 0-a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a-cx-
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a#b
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks a,b
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks "
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks \"
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks ^
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks .
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks [
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks ]
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks []
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks <
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks >
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks <>
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks ><
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks xa-c<
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks!
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm!
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm! a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmarks
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm a | echo "after"
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm a " comment
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm "a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delma
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delmark a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
try
  delm  a
catch
  echo v:exception
endtry
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks >
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks <>
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lv2Gl\<Esc>"
delmarks ><
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks >
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks <>
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 2G3lv1Gh\<Esc>"
delmarks ><
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks >
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks <>
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G2lV2G\<Esc>"
delmarks ><
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks >
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks <>
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 3GV1G\<Esc>"
delmarks ><
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks >
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks <>
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
execute "normal! 5Ggv\<Esc>" | echo line(".") col(".") mode()
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
call setpos("'<", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
call setpos("'>", [0, 4, 2, 0])
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
normal! 3Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
execute "normal! 1G1l\<C-V>2G2l\<Esc>"
delmarks ><
normal! 1Gdd
execute "normal! gv\<Esc>" | echo line(".") col(".")
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
normal! 1Gx3Gx
normal! mx
delmarks!
echo string(getchangelist()) string(getpos("'\""))
try
  normal! g;
catch
  echo v:exception
endtry
normal! 2Gx
echo map(getchangelist()[0], '[v:val.lnum, v:val.col]') getchangelist()[1]
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1G2lv2Gl\<Esc>"
execute "normal! ix\<Esc>"
delmarks!
execute "normal! gv\<Esc>" | echo line('.') col('.')
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
new
call setline(1, ['one', 'two'])
normal! 2GmA
let g:b = bufnr()
wincmd p
delmarks A
echo string(getpos("'A")) string(getbufline(g:b, 1, '$'))
normal! mA
delmarks A-B
echo string(getpos("'A")) string(getpos("'B"))
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks a
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks a-z
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks!
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks A
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks 0-9
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks "^.[]
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks <
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks >
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks <>
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks a-c x-
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
execute "normal! 1Gv2G\<Esc>"
execute "normal! 3Gix\<Esc>"
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
try
  delmarks yz
catch
  echo v:exception
endtry
echo g:l
sleep 1m
echo g:l
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
"---
call setline(1, ['alpha beta', 'gamma delta', 'epsilon', 'zeta eta', 'theta'])
normal! 1G2lma2G3lmb3Gmc4G1lmd5GmxmA1GmB2Gm0
new
call setline(1, ['one', 'two'])
normal! 2GmA
let g:b = bufnr()
wincmd p
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<abuf>'), v:event.name, v:event.line, v:event.col])
delmarks A
sleep 1m
echo g:l == [['A', string(g:b), 'A', 0, 0]] bufnr() == g:b
let g:o = [] | for m in ['a','b','c','d','x','A','B','0','<','>','[',']','.','^','"'] | call add(g:o, getpos("'" . m)[1:2]) | endfor | echo string(g:o)
