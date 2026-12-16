call mkdir("d")
call writefile(["a"], "f.x")
e d
echo bufnr('%') &modified &readonly line('$') bufname('%')
echo execute('ls!')
"---
call mkdir("d")
call writefile(["a"], "f.x")
e f.x
e d
echo bufnr('%') &modified &readonly bufname('%')
e f.x
echo bufnr('%')
"---
call mkdir("d")
call writefile(["a"], "f.x")
e f.x
sp d
echo winnr('$') bufname('%') &readonly
"---
e nosuchdir/x
echo bufname('%') &readonly
"---
call mkdir("d")
call writefile(["a"], "f.x")
badd d
b d
echo bufname('%') line('$')
echo execute('ls!')
"---
call mkdir("d")
call writefile(["a"], "f.x")
args f.x d
next
echo isdirectory(bufname("%")) bufnr("%")
"---
call mkdir("d")
call writefile(["a"], "f.x")
args f.x d
next
echo bufname("%") isdirectory(bufname("%")) argv()
echo execute("ls!")
"---
call mkdir("d")
e d/
echo bufname("%") bufnr("%")
echo execute("ls!")
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls!')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls!')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls x')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls x')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls +')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls +')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls x+')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls x+')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls -')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls -')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls a')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls a')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
set hidden
e f.x
e #
echo execute('ls h')
echo getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
e g.x
call setline(1, "z")
set hidden
e f.x
call setline(1, "y")
e #
echo execute('ls h')
echo getbufinfo('f.x')[0].changed

"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
let g:ev = []
au BufReadPre * call add(g:ev, 'BufReadPre')
au BufReadPost * call add(g:ev, 'BufReadPost')
au BufEnter * call add(g:ev, 'BufEnter')
au BufNew * call add(g:ev, 'BufNew')
au BufAdd * call add(g:ev, 'BufAdd')
au FileType * call add(g:ev, 'FileType')
au BufWinEnter * call add(g:ev, 'BufWinEnter')
au BufNewFile * call add(g:ev, 'BufNewFile')
au BufFilePre * call add(g:ev, 'BufFilePre')
au BufRead * call add(g:ev, 'BufRead')
au FileReadPre * call add(g:ev, 'FileReadPre')
au BufWinLeave * call add(g:ev, 'BufWinLeave')
au BufLeave * call add(g:ev, 'BufLeave')
e f.x
echo g:ev &ro &modified line('$') getbufinfo('f.x')[0].changed
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
e f.x
call setline(1, 'z')
let v:errmsg = ''
silent! w
echo v:errmsg &modified
silent! w!
echo v:errmsg &modified
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
e f.x
call setfperm('f.x', 'rw-------')
e
echo getline(1, '$') &ro
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
e f.x
let v:errmsg = ''
silent! w
echo v:errmsg
call setfperm('f.x', 'rw-------')
silent! w
echo v:errmsg readfile('f.x')
"---
call writefile(["a"], "f.x")
call setfperm('f.x', 'r--r--r--')
e f.x
echo &ro
call setfperm('f.x', 'rw-r--r--')
e
echo &ro
call setfperm('f.x', 'r--r--r--')
e!
echo &ro
"---
call writefile(["a"], "f.x")
call setfperm('f.x', 'r--r--r--')
e f.x
call setline(1, 'b')
echo &ro &modified
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
e f.x
file
echo execute('file')
"---
call writefile(["a"], "f.x")
call setfperm('f.x', 'r--------')
e f.x
echo execute('file')
call setfperm('f.x', '---------')
e
echo execute('file') getline(1, '$')
echo execute('ls')

"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
let g:ev = []
for e in ["BufReadPre","BufReadPost","BufEnter","BufNew","BufAdd","FileType","BufWinEnter","BufNewFile","BufRead","BufLeave","BufWinLeave"]
  execute 'au ' .. e .. ' * call add(g:ev, "' .. e .. '")'
endfor
badd f.x
let g:ev = []
b f.x
echo g:ev &ro line('$') bufname('%')
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
let g:ev = []
for e in ["BufReadPre","BufReadPost","BufEnter","BufNew","BufAdd","FileType","BufWinEnter","BufNewFile","BufRead","BufLeave","BufWinLeave"]
  execute 'au ' .. e .. ' * call add(g:ev, "' .. e .. '")'
endfor
argadd f.x
let g:ev = []
silent! last
echo g:ev &ro line('$') bufname('%') v:errmsg
"---
call writefile(["a"], "f.x")
call setfperm('f.x', '---------')
let g:ev = []
for e in ["BufReadPre","BufReadPost","BufEnter","BufWinEnter","BufRead"]
  execute 'au ' .. e .. ' * call add(g:ev, "' .. e .. '")'
endfor
badd f.x
let g:ev = []
sbuffer f.x
echo g:ev &ro line('$') bufname('%') winnr('$')
"---
call writefile(["a"], "f.x")
call setfperm('f.x', 'r--------')
badd f.x
b f.x
echo &ro
"---
call writefile(["a"], "f.x")
call writefile(["b"], "g.x")
call setfperm('f.x', '---------')
let g:ev = []
for e in ["BufReadPre","BufReadPost","BufEnter","BufWinEnter","BufRead","BufUnload"]
  execute 'au ' .. e .. ' * call add(g:ev, "' .. e .. '")'
endfor
e f.x
e g.x
bunload f.x
let g:ev = []
b f.x
echo g:ev &ro line('$')
