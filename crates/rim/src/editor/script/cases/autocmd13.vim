call setline(1, ['a', 'b'])
setlocal nomodified readonly
let g:l = []
au FileChangedRO * call add(g:l, ['RO', &readonly, &modified, expand('<abuf>')])
normal! x
echo g:l getline(1) &modified
normal! x
echo g:l
"---
call setline(1, ['a', 'b'])
setlocal nomodified readonly
let g:l = []
au FileChangedRO * call add(g:l, 'RO') | setlocal noreadonly
normal! x
echo g:l getline(1) &readonly
"---
call setline(1, ['a', 'b'])
setlocal nomodified readonly
let g:l = []
au FileChangedRO * call add(g:l, 'RO') | enew
normal! x
echo g:l bufnr() getline(1)
"---
call setline(1, ['a', 'b'])
setlocal nomodified readonly
au FileChangedRO * try | split | catch | echo v:exception | endtry | try | file other | catch | echo v:exception | endtry | try | edit other | catch | echo v:exception | endtry | file | echo winnr('$')
normal! x
"---
call setline(1, ['a', 'b'])
setlocal nomodified readonly
au FileChangedRO * echo 'RO' | call setline(2, 'changed')
normal! x
echo getline(1, '$')
