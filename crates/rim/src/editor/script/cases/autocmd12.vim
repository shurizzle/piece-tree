call writefile(['a', 'b'], 'f.txt')
call writefile(['r1', 'r2'], 'r.txt')
let g:l = []
for ev in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufNew', 'BufAdd', 'BufEnter', 'BufWinEnter', 'BufNewFile', 'FileReadPre', 'FileReadPost']
  exe 'au' ev '* call add(g:l, "' .. ev .. ' " .. expand("<amatch>:t") .. " " .. expand("<afile>:t"))'
endfor
e f.txt
let g:l = []
call setline(1, 'x')
e!
echo g:l getline(1, '$')
let g:l = []
r r.txt
echo g:l getline(1, '$')
"---
call writefile(['a', 'b'], 'f.txt')
call writefile(['r1', 'r2'], 'r.txt')
let g:l = []
for ev in ['BufReadPre', 'BufReadPost', 'BufReadCmd', 'BufNewFile', 'BufEnter', 'FileReadPre', 'FileReadPost', 'FileReadCmd']
  exe 'au' ev '* call add(g:l, "' .. ev .. ' " .. expand("<amatch>:t") .. " " .. expand("<afile>:t") .. " " .. line("''["))'
endfor
e f.txt
echo g:l getline(1, '$') &modified
let g:l = []
call setline(1, 'x')
e!
echo g:l getline(1, '$')
let g:l = []
e nofile.txt
echo g:l getline(1, '$')
let g:l = []
r r.txt
echo g:l getline(1, '$')
r missing.txt
echo g:l getline(1, '$')
"---
call writefile(['a', 'b'], 'f.txt')
let g:l = []
au BufReadCmd f.txt call add(g:l, 'Cmd ' .. bufname()) | call setline(1, ['from', 'cmd']) | setlocal nomodified
au BufReadPost * call add(g:l, 'Post')
e f.txt
echo g:l getline(1, '$') &modified
au! BufReadCmd
e!
echo g:l getline(1, '$')
