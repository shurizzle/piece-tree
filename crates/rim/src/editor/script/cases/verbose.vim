call writefile(['let g:x = 1', 'source b.vim', 'let g:y = 2'], 'a.vim')
call writefile(['let g:z = 3'], 'b.vim')
set verbose=2
source a.vim
source nosuch.vim
set verbose=0
"---
call writefile(['let g:x = 1'], 'a.vim')
verbose source a.vim
2verbose source a.vim
1verbose source a.vim
source a.vim
"---
call writefile(['let g:x = 1', 'source b.vim'], 'a.vim')
call writefile(['let g:z = 3'], 'b.vim')
echo execute('2verbose source a.vim')
"---
function! F(a)
  return a:a + 1
endfunction
set verbose=12
call F(2)
set verbose=14
call F(2)
call F([1, {'a': 2}, 'x'])
call F('long' . repeat('x', 200))
set verbose=0
"---
function! F(a)
  return [a:a]
endfunction
function! G()
  return F(1)
endfunction
set verbose=12
call G()
set verbose=0
"---
function! F()
  throw 'oops'
endfunction
set verbose=12
try | call F() | catch | endtry
set verbose=0
"---
function! F() abort
  echo nosuchvar
endfunction
set verbose=12
try | call F() | catch | endtry
call F()
set verbose=0
"---
set verbose=13
try | throw 'a' | catch | echo 'c' | endtry
try | throw 'b' | finally | echo 'f' | endtry
"---
set verbose=13
try
  try | throw 'x' | endtry
catch
endtry
"---
set verbose=14
function! F()
  try
    return 5
  finally
    echo 'fin'
  endtry
endfunction
call F()
set verbose=0
"---
set verbose=14
for i in [1,2]
  try
    continue
  finally
    echo 'a'
  endtry
endfor
for i in [1,2]
  try
    break
  finally
    echo 'b'
  endtry
endfor
"---
set verbose=14
try
  throw 'e1'
finally
  echo 'f'
endtry
"---
set verbose=14
try
  try
    throw 'e1'
  finally
    throw 'e2'
  endtry
catch
endtry
"---
set verbose=14
function! F()
  try
    return 5
  finally
    return 6
  endtry
endfunction
call F()
"---
set verbose=14
function! F()
  try
    finish
  finally
    echo 'x'
  endtry
endfunction
call F()
"---
set verbose=14
try
  echo nosuchvar
finally
  echo 'f'
endtry
"---
set verbose=15
let g:a = 1
let g:b = 2 | let g:c = 3
set verbose=0
"---
call writefile(['let g:a = 1', 'let g:b = 2'], 'a.vim')
set verbose=15
source a.vim
set verbose=16
let g:q = 1
set verbose=0
"---
set shell=/bin/sh
set verbose=4
echo system('echo hi')
echo system(['/bin/echo', 'a b'])
echo systemlist('echo '.repeat('x', 300))
set verbose=3
echo system('echo hi')
"---
set verbose=1
pwd
set verbose=0
pwd
cd .
set verbose=5
cd .
"---
call writefile(['function! F()', '  echo 1', 'endfunction', 'function! G(a, b)', 'endfunction'], 'a.vim')
source a.vim
verbose function F
verbose function G
verbose function
function F
function
"---
call writefile(['function! F() abort', '  echo 1', 'endfunction'], 'a.vim')
source a.vim
set verbose=1
function F
function! F
set verbose=0
"---
set vfile=vlog
set verbose=2
echo 'x'
verbose hi Search
set verbose=0
set vfile=
echo readfile('vlog')
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
set vfile=vlog
verbose hi Foo
hi Foo
set vfile=
echo readfile('vlog')
"---
set vfile=vlog
set verbose=2
call writefile(['let g:a = 1'], 'a.vim')
source a.vim
set verbose=0
set vfile=
echo "\n".string(readfile('vlog'))
"---
set vfile=vlog
echo 'shown'
set vfile=
echo readfile('vlog')
"---
set vfile=nosuchdir/x
echo &vfile
"---
set vfile=vlog
set vfile=vlog2
echo 'a'
set vfile=
echo readfile('vlog') filereadable('vlog2')
"---
function! F()
  return 7
endfunction
set vfile=vlog
set verbose=12
call F()
set verbose=0
set vfile=
echo readfile('vlog')
"---
set vfile=vlog
set verbose=13
try | throw 'zz' | catch | endtry
set verbose=0
set vfile=
echo readfile('vlog')
"---
set sw=4 ts=4
setlocal sw=2 ts=8
setglobal sw? ts?
setlocal sw? ts?
set sw? ts?
setglobal sw=5
setglobal sw?
setlocal sw?
