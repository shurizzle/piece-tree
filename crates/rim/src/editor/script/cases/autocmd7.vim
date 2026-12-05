call writefile(['x', 'y'], 'f1.x')
e f1.x
for ev in ['BufNew','BufAdd','BufWritePre','BufWritePost','FileWritePre','FileWritePost','FileAppendPre','FileAppendPost','FileReadPre','FileReadPost','BufFilePre','BufFilePost'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t") v:cmdbang' | endfor
w
w!
1w! part.x
w >> part.x
w! other.x
r part.x
file renamed.x
0file
"---
call writefile(['x'], 'f1.x')
e f1.x
autocmd BufWriteCmd *.x echo 'cmd' expand('<afile>:t') | set nomodified
call setline(1, 'changed')
w
echo &modified readfile('f1.x')
autocmd! BufWriteCmd
autocmd FileWriteCmd *.x echo 'fcmd' expand('<afile>:t')
call setline(2, 'more')
1w! p.x
echo filereadable('p.x')
"---
enew
setlocal buftype=acwrite
file ac.x
w
autocmd BufWriteCmd ac.x echo 'wrote' &bt
w
autocmd! BufWriteCmd
autocmd BufWriteCmd ac.x echo 'still'
call setline(1, 'x')
w
echo &modified
"---
call writefile(['x'], 'f1.x')
e f1.x
autocmd BufWritePre * bwipe!
w
autocmd! BufWritePre
autocmd BufFilePre * enew
file zz.x
echo bufname('%')
