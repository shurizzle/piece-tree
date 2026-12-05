call writefile(['x'], 'f1.txt') | call writefile(['y'], 'f2.txt')
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
e f1.txt
e f2.txt
e new.txt
enew
b f2.txt
bd f1.txt
bw! 2
badd zz.txt
"---
call writefile(['x'], 'f1.txt') | call writefile(['y'], 'f2.txt')
e f1.txt
set hidden
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
e f2.txt
e #
bunload 2
b 2
bw 1
"---
call writefile(['x'], 'f1.txt')
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
setlocal bufhidden=wipe
e f1.txt
setlocal bufhidden=unload
enew
autocmd BufLeave * ++once enew
b 1
"---
call writefile(['x'], 'f1.x')
autocmd BufReadPost f1.x setlocal ft=foo
autocmd FileType * echo 'ft' expand('<amatch>')
e f1.x
autocmd! BufReadPost
autocmd BufReadPre * echo 'pre' &ft
bw
e f1.x
