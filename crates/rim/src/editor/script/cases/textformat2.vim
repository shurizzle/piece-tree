set tw=20
set fo=tcq
call setline(1, ['one two three four five six seven eight', 'nine ten eleven'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqq
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqgq
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gww
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta', 'iota kappa'])
normal! gg
normal gw2j
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal! gq}
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcqj
call setline(1, ['// alpha beta gamma delta', '// epsilon zeta eta theta'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcqn
call setline(1, ['1. alpha beta gamma delta epsilon', '2. zeta eta theta'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['/* alpha beta gamma delta', ' * epsilon zeta eta theta */'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal! Vj
exe "normal gq"
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal! vj
exe "normal gq"
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
set formatexpr=MyFex()
function! MyFex() abort
  call setline(v:lnum, 'FEX ' . v:count . ' ' . v:char)
  return 0
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.') v:errmsg
"---
set tw=15
set fo=tcq
set formatexpr=MyFex2()
function! MyFex2() abort
  let g:fex = [v:lnum, v:count, v:char]
  return 1
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.') g:fex
"---
set tw=15
set fo=tcq
set formatprg=tr\ a-z\ A-Z
call setline(1, ['alpha beta gamma delta', 'epsilon zeta'])
normal! gg
normal gqj
echo getline(1, '$') line('.') col('.')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqj
echo getline(1, '$')
normal! u
echo getline(1, '$')
"---
set tw=15
set fo=tcq
call setline(1, ['alpha beta gamma delta epsilon zeta', 'eta theta'])
normal! gg
normal gqj
echo getline(1, '$') getpos("'[") getpos("']")
