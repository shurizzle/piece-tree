call writefile(['x'], 'f1.x')
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile','WinNew','WinEnter','WinLeave','WinClosed'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
sp f1.x
wincmd w
close
vnew
only!
"---
call writefile(['x'], 'f1.x')
e f1.x
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile','WinNew','WinEnter','WinLeave','WinClosed'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
sp
new
wincmd t
wincmd b
2close
q
wincmd p
"---
call writefile(['x'], 'f1.x')
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile','WinNew','WinEnter','WinLeave','WinClosed'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
autocmd WinLeave * ++once only
sp f1.x
wincmd w
echo winnr('$')
"---
for ev in ['BufNew','BufAdd','BufDelete','BufWipeout','BufUnload','BufHidden','BufEnter','BufLeave','BufWinEnter','BufWinLeave','BufReadPre','BufReadPost','BufNewFile','WinNew','WinEnter','WinLeave','WinClosed'] | exe 'autocmd' ev '* echo "' .. ev .. '" expand("<abuf>") fnamemodify(expand("<afile>"), ":t") fnamemodify(expand("<amatch>"), ":t")' | endfor
autocmd WinEnter * ++once echo 'win' winnr() bufnr()
botright split
topleft vsplit
hide
