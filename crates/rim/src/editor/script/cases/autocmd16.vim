set hidden
new
call setline(1, ['x', 'vim: set ts=3 nu sw=5 wrap nolist fdm=marker et :'])
let g:b = bufnr()
set nowrap list
hide
au User * let g:n = get(g:, 'n', 0) + 1
doautoall User
echo getbufvar(g:b, '&ts') getbufvar(g:b, '&sw') getbufvar(g:b, '&et') &nu &wrap &list &fdm &ts g:n
"---
set hidden
new
call setline(1, ['x', 'vim: set ts=3 nu sw=5 :'])
let g:b = bufnr()
wincmd p
au User * :
doautoall User
echo getbufvar(g:b, '&ts') getbufvar(g:b, '&sw') &nu
wincmd p
echo &nu
"---
set hidden
new
call setline(1, ['x', 'vim: set nu ts=x sw=5 :'])
let g:b = bufnr()
hide
au User * :
try
  doautoall User
catch
  echo v:exception
endtry
echo getbufvar(g:b, '&ts') getbufvar(g:b, '&sw') &nu
"---
set hidden
new
call setline(1, ['x', 'vim: set nonu invlist cul ts=4 :'])
let g:b = bufnr()
hide
au User * :
doautoall <nomodeline> User
echo getbufvar(g:b, '&ts') &cul
doautoall User
echo getbufvar(g:b, '&ts') &cul &list
"---
call writefile(['a', 'b'], 'f.txt')
let g:l = []
au BufReadPre f.txt call add(g:l, [line('$'), getline(1), &modified, b:changedtick]) | call writefile(['x', 'y', 'z'], 'f.txt')
au BufReadPost f.txt call add(g:l, ['post', line('$'), getline(1), line("'["), line("']")])
edit f.txt
echo g:l getline(1, '$') &modified b:changedtick &ro
"---
call writefile(['a', 'b'], 'f.txt')
let g:l = []
au BufReadPre f.txt call delete('f.txt')
au BufReadPost f.txt call add(g:l, 'post')
try
  edit f.txt
catch
  echo v:exception
endtry
echo g:l getline(1, '$') &ro bufname()
"---
call writefile(['a', 'b'], 'f.txt')
let g:l = []
au BufReadPre f.txt enew
au BufReadPost f.txt call add(g:l, 'post')
try
  edit f.txt
catch
  echo v:exception
endtry
echo g:l bufname() getbufline('f.txt', 1, '$') getbufvar('f.txt', '&ro')
"---
call writefile(['a', 'b'], 'f.txt')
let g:l = []
au BufReadPre f.txt throw 'oops'
au BufReadPost f.txt call add(g:l, 'post')
try
  edit f.txt
catch
  echo v:exception
endtry
echo g:l getline(1, '$') &ro
"---
call writefile(['r1', 'r2'], 'r.txt')
call setline(1, ['one', 'two'])
let g:l = []
au FileReadPre r.txt call add(g:l, [line('$'), line("'["), line("']")]) | call writefile(['n1', 'n2', 'n3'], 'r.txt')
au FileReadPost r.txt call add(g:l, ['post', line("'["), line("']")])
1read r.txt
echo g:l getline(1, '$')
"---
call writefile(['r1', 'r2'], 'r.txt')
call setline(1, ['one', 'two'])
au FileReadPre r.txt call delete('r.txt')
try
  read r.txt
catch
  echo v:exception
endtry
echo getline(1, '$') &ro
"---
call writefile(['r1', 'r2'], 'r.txt')
call setline(1, ['one', 'two'])
au FileReadPre r.txt new
try
  read r.txt
catch
  echo v:exception
endtry
echo getline(1, '$') winnr('$') getbufvar(1, '&ro')
"---
call setline(1, ['one', 'two'])
let g:n = 0
au FileReadPre nofile.txt let g:n += 1
try
  read nofile.txt
catch
  echo v:exception
endtry
echo g:n
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
let g:l = []
au BufWinLeave * call add(g:l, ['BWL', expand('<afile>'), bufname(), winnr('$')])
au BufHidden * call add(g:l, ['BH', expand('<afile>'), bufname()])
au BufUnload * call add(g:l, ['BU', expand('<afile>'), bufname()])
edit g.txt
buffer f.txt
enew
echo g:l
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
let g:l = []
au BufWinLeave * call add(g:l, ['BWL', expand('<afile>'), bufname(), winnr('$')])
au BufHidden * call add(g:l, ['BH', expand('<afile>'), bufname()])
au BufUnload * call add(g:l, ['BU', expand('<afile>'), bufname()])
edit g.txt
split f.txt
close
hide
echo g:l
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
split g.txt
let g:l = []
au BufWinLeave * call add(g:l, ['BWL', expand('<afile>'), bufname(), winnr('$')])
au BufHidden * call add(g:l, ['BH', expand('<afile>'), bufname()])
au BufUnload * call add(g:l, ['BU', expand('<afile>'), bufname()])
wincmd j
2close
echo g:l bufname()
set hidden
split g.txt
1close!
echo g:l
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
edit g.txt
let g:l = []
au BufWinLeave * call add(g:l, ['BWL', expand('<afile>'), bufname()])
au BufHidden * call add(g:l, ['BH', expand('<afile>'), bufname()])
au BufUnload * call add(g:l, ['BU', expand('<afile>'), bufname()])
au BufDelete * call add(g:l, ['BD', expand('<afile>'), bufname()])
bdelete
setlocal bufhidden=wipe
edit g.txt
echo g:l bufname()
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
let g:l = []
au BufWinLeave f.txt call add(g:l, ['BWL', bufname()]) | edit g.txt
au BufHidden * call add(g:l, ['BH', expand('<afile>'), bufname()])
au BufEnter * call add(g:l, ['BE', bufname()])
enew
echo g:l bufname()
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
call setline(1, 'A')
edit g.txt
call setline(1, 'B')
edit h.txt
let g:l = []
au BufWritePre * call add(g:l, ['pre', expand('<afile>'), bufname(), getline(1)])
au BufWritePost * call add(g:l, ['post', expand('<afile>'), bufname(), &modified])
silent wall
echo g:l bufname() readfile('f.txt') readfile('g.txt')
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit f.txt
call setline(1, 'A')
split g.txt
call setline(1, 'B')
let g:l = []
au BufWritePre * call add(g:l, ['pre', expand('<afile>'), bufname(), winnr()])
silent wall
echo g:l bufname() winnr()
"---
set hidden
call writefile(['a'], 'f.txt')
edit f.txt
call setline(1, 'A')
enew
let g:l = []
au BufWritePre f.txt call setline(2, 'added') | call add(g:l, bufname())
silent wall
echo g:l readfile('f.txt') line('$')
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
edit g.txt
edit f.txt
setlocal readonly
let g:l = []
au FileChangedRO * try | exe "normal! \<C-^>" | catch | call add(g:l, v:exception) | endtry | call add(g:l, bufname())
normal! x
echo g:l bufname() getline(1)
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b', 'c'], 'g.txt')
edit g.txt
normal! jmA
edit f.txt
setlocal readonly
let g:l = []
au FileChangedRO * try | exe "normal! 'A" | catch | call add(g:l, v:exception) | endtry | call add(g:l, bufname())
normal! x
echo g:l bufname()
"---
set hidden
call writefile(['a'], 'f.txt')
call writefile(['b', 'c'], 'g.txt')
edit g.txt
edit f.txt
setlocal readonly
let g:l = []
au FileChangedRO * try | exe "normal! \<C-O>" | catch | call add(g:l, v:exception) | endtry | call add(g:l, bufname())
normal! x
echo g:l bufname()
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
call writefile(['c'], 'h.txt')
args f.txt g.txt h.txt
let g:l = []
au QuitPre * call add(g:l, 'QuitPre')
au ExitPre * call add(g:l, 'ExitPre')
try
  quit
catch
  echo v:exception
endtry
echo g:l
echo 'next'
try
  quit
catch
  echo v:exception
endtry
echo g:l
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
args f.txt g.txt
try
  quit
catch
  echo v:exception
endtry
try
  quit
catch
  echo v:exception
endtry
echo 'NOT'
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
args f.txt g.txt
next
let g:l = []
au ExitPre * call add(g:l, 'ExitPre') | echo g:l
first
quit
echo 'NOT'
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
call writefile(['c'], 'h.txt')
args f.txt g.txt h.txt
split
try
  quit
catch
  echo v:exception
endtry
echo winnr('$')
try
  quit
catch
  echo v:exception
endtry
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
args f.txt g.txt
au ExitPre * echo 'ExitPre'
quit!
echo 'NOT'
"---
call writefile(['a'], 'f.txt')
call writefile(['b'], 'g.txt')
args f.txt g.txt
let g:l = []
au QuitPre * call add(g:l, 'QuitPre')
au ExitPre * call add(g:l, 'ExitPre')
au FileChangedRO * try | quit | catch | call add(g:l, v:exception) | endtry
setlocal readonly
normal! x
echo g:l
"---
let g:l = []
au WinNewPre * try | split | catch | call add(g:l, v:exception) | endtry
split
echo g:l winnr('$')
"---
let g:l = []
split
au WinNewPre * try | close | catch | call add(g:l, v:exception) | endtry
split
echo g:l winnr('$')
"---
let g:l = []
split
au WinNewPre * try | only | catch | call add(g:l, v:exception) | endtry
vsplit
echo g:l winnr('$')
"---
let g:l = []
split
au WinNewPre * try | hide | catch | call add(g:l, v:exception) | endtry
au WinNewPre * try | wincmd K | catch | call add(g:l, v:exception) | endtry
au WinNewPre * try | quit | catch | call add(g:l, v:exception) | endtry
au WinNewPre * try | new | catch | call add(g:l, v:exception) | endtry
split
echo g:l winnr('$')
"---
let g:l = []
split
au WinNewPre * try | 2close | catch | call add(g:l, v:exception) | endtry
au WinNewPre * try | exe "normal! \<C-W>o" | catch | call add(g:l, v:exception) | endtry
au WinNewPre * try | resize 3 | catch | call add(g:l, v:exception) | endtry
new
echo g:l winnr('$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<C-G>\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<C-G>\<C-G>\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<C-T>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-T>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<Esc>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("?foo\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("?foo\<C-T>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("?foo\<C-T>\<C-T>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/fo\<C-G>o\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo/\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo/e\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
try
  silent call feedkeys("/\<C-G>\<CR>", 'xt')
catch
  echo v:exception
endtry
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
try
  silent call feedkeys("//\<C-G>\<CR>", 'xt')
catch
  echo v:exception
endtry
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
try
  silent call feedkeys("/zzz\<C-G>\<CR>", 'xt')
catch
  echo v:exception
endtry
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo\<C-G>\<C-G>\<BS>o\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/o\<C-G>\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/o\<C-T>\<C-T>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/x\<C-G>\<CR>", 'xt')
echo line('.') col('.') line("''") col("''")
"---
set noincsearch
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
let g:p = []
silent! call feedkeys("/foo\<C-G>\<Cmd>call add(g:p, [len(getcmdline()), char2nr(getcmdline()[-1:])])\r\<BS>\<CR>", 'xt')
silent! call feedkeys(":\<C-T>\<Cmd>call add(g:p, [len(getcmdline()), char2nr(getcmdline()[-1:])])\r\<Esc>", 'xt')
echo g:p line('.') col('.')
"---
set noincsearch
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
try
  silent call feedkeys("/foo\<C-T>\<C-H>\<CR>", 'xt')
catch
  echo v:exception
endtry
echo line('.') col('.')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent call feedkeys("/foo/e\<CR>", 'xt')
echo line('.') col('.')
"---
call writefile(['a', 'b'], 'f.txt')
call writefile(['', 'c'], 'g.txt')
call writefile([], 'h.txt')
au BufReadPre f.txt call setline(1, ['x', 'y'])
au BufReadPre g.txt call append(0, 'z')
au BufReadPre h.txt call setline(1, 'w')
au BufReadPost * echo expand('<afile>') getline(1, '$') &modified line("'[")
edit f.txt
echo line("']") b:changedtick
edit g.txt
echo line("']")
edit h.txt
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
setlocal number list
edit! f.txt
call setline(1, 'changed')
setlocal nonumber nolist foldcolumn=2
enew
setlocal number
split
au BufWritePre f.txt echo winnr() winnr('$') win_getid() &number &list &foldcolumn win_gettype() bufnr() winbufnr(0) line('.') bufwinnr('f.txt') win_gettype(1) win_gettype(9)
wall
echo 'after' winnr() winnr('$') win_getid() win_gettype()
doautoall BufWritePre
au! BufWritePre
call setline(1, 'x')
call setbufline('f.txt', 1, 'y')
echo getbufline('f.txt', 1, '$')
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'split' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'close' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'only' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'hide' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'quit' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'wincmd w' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'wincmd o' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'new' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'resize 3' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'vsplit' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'wincmd K' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'redraw' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call writefile(['a', 'b'], 'f.txt')
set hidden
edit! f.txt
call setline(1, 'changed3')
enew
let g:r = []
au BufWritePre f.txt try | exe 'enew' | call add(g:r, 'ok ' .. winnr() .. '/' .. winnr('$') .. ' ' .. win_gettype() .. ' ' .. bufname()) | catch | call add(g:r, v:exception) | endtry
wall
echo g:r winnr('$') bufname() winnr()
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("d/foo\<C-G>\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("d/foo\<C-G>\<C-G>\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("d2/foo\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("d/foo\<C-T>\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("c?foo\<C-G>\<CR>X\<Esc>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("?foo/e\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("G$?foo/e\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("G$?foo/e-1\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call setline(1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo'])
silent! call feedkeys("3G?foo/e\<CR>", 'xt')
echo line('.') col('.') getline(1, '$')
"---
call writefile(['x'], 'sw.txt')
e! sw.txt
call setline(1, 'y')
echo execute('silent wall')
call setline(1, 'z')
echo execute('silent update')
