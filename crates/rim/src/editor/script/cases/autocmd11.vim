call setline(1, ['one', 'two', 'three', 'two'])
autocmd QuitPre * echo 'QuitPre' expand('<abuf>') winnr('$') v:exitreason
autocmd ExitPre * echo 'ExitPre' expand('<abuf>') v:exitreason
autocmd WinNewPre * echo 'WinNewPre' winnr('$') string(expand('<afile>')) string(expand('<amatch>'))
split
quit
new
call setline(1, 'x')
quit
quit!
vsplit
2quit
echo winnr('$') string(v:exitreason)
setlocal modified
qall
echo string(v:exitreason)
setlocal nomodified
"---
call setline(1, ['one', 'two', 'three', 'two'])
autocmd SearchWrapped * echo 'Wrapped' line('.') string(expand('<amatch>')) string(expand('<abuf>'))
normal! G
silent execute "normal! /two\<CR>"
silent normal! n
silent normal! n
silent normal! 3n
silent normal! N
silent normal! *
s/two/TWO/e
"---
call setline(1, ['3', '1', '2'])
autocmd ShellFilterPost * echo 'ShellFilterPost' getline(1, '$')
autocmd FilterWritePre * echo 'FilterWritePre' getline(1, '$') v:cmdarg
autocmd FilterWritePost * echo 'FilterWritePost' getline(1, '$')
autocmd FilterReadPre * echo 'FilterReadPre' getline(1, '$')
autocmd FilterReadPost * echo 'FilterReadPost' getline(1, '$')
%!sort
r !echo hi
1,2!tac
echo getline(1, '$')
