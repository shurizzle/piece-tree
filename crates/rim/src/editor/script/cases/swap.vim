set updatecount=200
set directory=.
call writefile(['one', 'two'], 'a.txt')
e a.txt
let g:s = swapname('%')
call setline(1, 'ONE')
preserve
let g:i = swapinfo(g:s)
let g:i.user = g:i.user ==# '' ? '' : 'user'
let g:i.host = g:i.host ==# '' ? '' : 'host'
let g:m = execute('swapname')
echo g:s filereadable(g:s) substitute(g:i.fname, '.*/', '', '') g:i.version g:i.dirty g:i.user substitute(g:m, "[\n]", '', 'g')
"---
set updatecount=200
call mkdir('d', 'p')
call mkdir('sub', 'p')
call writefile(['x'], 'f1.txt')
call writefile(['x'], 'f2.txt')
call writefile(['x'], 'f3.txt')
call writefile(['x'], 'sub/f4.txt')
call writefile(['x'], 'f5.txt')
set directory=.
e f1.txt
let g:s1 = swapname('%')
bdelete!
set directory=d/
e f2.txt
let g:s2 = swapname('%')
bdelete!
set directory=./sub
e f3.txt
let g:s3 = swapname('%')
bdelete!
set directory=.
e sub/f4.txt
let g:s4 = swapname('%')
bdelete!
set directory=d//
e f5.txt
let g:s5 = swapname('%')
echo g:s1 g:s2 g:s3 g:s4 substitute(substitute(g:s5, '%', '/', 'g'), getcwd(), 'CWD', 'g')
"---
set updatecount=200
set directory=.
set shortmess+=A
call writefile(['one'], 'f.txt')
call writefile(['x'], '.f.txt.swp')
e f.txt
echo swapname('%') filereadable('.f.txt.swo')
"---
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
autocmd! nvim.swapfile
autocmd SwapExists * let g:seen = substitute(v:swapname, '.*/', '', '')
autocmd SwapExists * let v:swapchoice = 'o'
e f.txt
echo g:seen &readonly swapname('%') getline(1) filereadable('.f.txt.swp')
"---
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
autocmd! nvim.swapfile
autocmd SwapExists * let g:seen = substitute(v:swapname, '.*/', '', '')
autocmd SwapExists * let v:swapchoice = 'e'
e f.txt
echo g:seen &readonly swapname('%') getline(1) filereadable('.f.txt.swp')
"---
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
autocmd! nvim.swapfile
autocmd SwapExists * let g:seen = substitute(v:swapname, '.*/', '', '')
autocmd SwapExists * let v:swapchoice = 'd'
e f.txt
echo g:seen &readonly swapname('%') getline(1) filereadable('.f.txt.swp')
"---
set updatecount=0
set directory=.
echo swapname('%')
let g:m = execute('swapname')
echo substitute(g:m, "[\n]", '', 'g')
preserve
"---
set directory=.
set updatecount=0
call writefile(['x'], 'f.txt')
e f.txt
call setline(1, 'y')
let g:a = swapname('%')
set updatecount=200
let g:b = swapname('%')
set noswapfile
let g:c = swapname('%')
set swapfile
let g:d = swapname('%')
echo g:a g:b g:c g:d filereadable('.f.txt.swp')
"---
autocmd! nvim.swapfile
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
let l = blob2list(readblob('saved.swp'))
for i in range(24, 107)
  let l[i] = 0
endfor
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
call writefile(list2blob(l), '.f.txt.swp')
call system('touch -t 202001010000 f.txt .f.txt.swp')
let g:out = execute('e f.txt')
echo substitute(g:out, 'owned by: [^ ]*', 'owned by: user', '')
echo &readonly swapname('%') getline(1)
"---
set directory=.
call writefile(['x'], 'a.txt')
call writefile(['x'], 'b.txt')
call writefile(['x'], '.b.txt.swp')
e a.txt
write! b.txt
echo filereadable('b.txt') readfile('b.txt')
silent! write! b.txt
echo readfile('b.txt')
"---
set updatecount=200
set directory=.
call writefile(['one', 'two'], 'f.txt')
e f.txt
call setline(1, 'ONE')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
let l = blob2list(readblob('.f.txt.swp'))
for i in range(24, 27)
  let l[i] = 0
endfor
call writefile(list2blob(l), '.f.txt.swp')
enew
recover f.txt
echo getline(1, '$') &modified
"---
set updatecount=200
set directory=.
call writefile(['one', 'two'], 'f.txt')
e f.txt
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
let l = blob2list(readblob('.f.txt.swp'))
for i in range(24, 27)
  let l[i] = 0
endfor
call writefile(list2blob(l), '.f.txt.swp')
enew
recover f.txt
echo getline(1, '$') &modified
"---
set directory=.
enew
recover nosuchfile
"---
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
let g:out = execute('e f.txt')
echo g:out =~# 'W325: Ignoring swapfile from Nvim process ' &readonly swapname('%') getline(1)
"---
set updatecount=200
set directory=.
call writefile(['one'], 'f.txt')
e f.txt
call setline(1, 'changed')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
autocmd! nvim.swapfile
autocmd SwapExists * let v:swapchoice = 'o'
let g:out = execute('e f.txt')
echo g:out =~# 'W325' &readonly swapname('%') getline(1)
"---
set updatecount=200
set directory=.
call writefile(['one', 'two'], 'f.txt')
e f.txt
call setline(1, 'ONE')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
call rename('saved.swp', '.f.txt.swp')
enew
let g:out = execute('recover f.txt')
echo g:out =~# 'Recovery completed. You should check if everything is OK.' g:out =~# 'Note: process STILL RUNNING: ' &modified getline(1)
"---
set updatecount=200
set directory=.
call writefile(['one', 'two'], 'f.txt')
e f.txt
call setline(1, 'ONE')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
let l = blob2list(readblob('saved.swp'))
for i in range(24, 107)
  let l[i] = 0
endfor
call writefile(list2blob(l), '.f.txt.swp')
call writefile(list2blob(l), '.f.txt.swo')
enew
call feedkeys("2\r", 't')
let g:out = execute('recover f.txt')
echo substitute(substitute(g:out, 'dated: [^\n]*', 'dated: D', 'g'), 'file name: [^\n]*/', 'file name: ', 'g')
echo bufname() getline(1, '$') &modified
"---
set updatecount=200
set directory=.
call writefile(['one', 'two'], 'f.txt')
e f.txt
call setline(1, 'ONE')
preserve
let g:sw = swapname('%')
call rename(g:sw, 'saved.swp')
bdelete!
let l = blob2list(readblob('saved.swp'))
for i in range(24, 107)
  let l[i] = 0
endfor
call writefile(list2blob(l), '.f.txt.swp')
call writefile(['not a swap file'], '.f.txt.swo')
enew
call feedkeys("\r", 't')
let g:out = execute('recover f.txt')
echo substitute(substitute(g:out, 'dated: [^\n]*', 'dated: D', 'g'), 'file name: [^\n]*/', 'file name: ', 'g')
echo bufname() getline(1, '$') &modified
