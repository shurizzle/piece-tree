call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
call R('%!LC_ALL=C sort')
call S()
silent normal! u
call S()
silent execute "normal! \<C-r>"
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('2,3!tr a-z A-Z')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
call R('2,3!tr a-z A-Z')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
normal! 2Gma
normal! 4Gmb
call R('2,3!cat')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
normal! 2Gma
normal! 4Gmb
call R('2,3!echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
normal! 2Gma
normal! 3Gmb
call R('2,3!printf "1\n2\n3\n4\n"')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
normal! 2Gma
normal! 4Gmb
call R('2,3!true')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('%!true')
call S()
silent normal! u
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('2,3!echo err >&2; cat; exit 3')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('2!cat')
call R('3!!')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('1!echo a\! b')
call R('2!!')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
call R('2!echo %:t')
call S()
call R('3!echo #')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('$!tr a-z A-Z')
call S()
call R('1!tr a-z A-Z')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
normal! 3G
call R('.,+1!LC_ALL=C sort -r')
call S()

call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('%!printf x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0 nomodified
call R('2,3!cat')
call S()
silent normal! u
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('0!cat')
call S()
call R('2,1!cat')
call S()
call R('9!cat')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('%!echo nonexistent_cmd_zz: command not found >&2; exit 127')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent 2,3!echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('2,3!cat')
call S()
silent normal! u
silent normal! g-
call S()
silent undo 0
call S()
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
call R('%!LC_ALL=C sort')
call S()
silent normal! u
call S()
silent execute "normal! \<C-r>"
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent! 2,3!echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent r !echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent 2,3!echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent r !echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent 2,3!echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent! r !echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent! 2,3!echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent! r !echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R('silent! 2,3!echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R(' r !echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R(' 2,3!echo x; exit 2')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R(' r !echo x')
call S()

"---
call writefile(['b', 'a', '  c', 'd', 'e'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] getpos("'a")[1:2] getpos("'b")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction
set shell=/bin/sh
set report=0
call R(' 2,3!echo x')
call S()
