call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
set report=0
set shell=/bin/sh
normal! ma
echo line('$')
2,3d
normal! 3G
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %:t')
echo changenr()
call R('r !echo ''%''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo b:changedtick
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo out; echo err >&2')
call R('$r !echo end')
echo line('$')
call R('r !printf ''no eol''')
call S()
call R('r !')
call R('r !echo out; echo err >&2')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
call R('r !echo x ! y')
call R('r !printf ''   ind\n''')
echo changenr()
buffer 1
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo getline('.')
call R('r !!')
echo b:changedtick
normal! u
call R('r !echo hi')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\!b')
echo b:changedtick
call R('r !printf ''a\0b\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\0b\n''')
echo getline('.')
call R('0r !echo top')
call S()
3
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo \%')
call R('r !echo %:t')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! echo hi')
call R('r !printf ''''')
call R('r !false')
echo changenr()
normal! ma
call R('r !echo ${HOME+set} | wc -c')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !!')
call R('r !printf ''x\ny\nz\nw\nv''')
echo getpos("'a")[1:2]
set ff=unix
echo v:shell_error
call R('2r !printf ''x\n  y\nz''')
echo undotree().seq_cur
call R('r !printf ''''')
echo getline('.')
call R('r !echo %')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\!b')
call R('r !echo a\!b')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
call R('r !printf ''a\0b\n''')
call S()
call R('2r !printf ''x\n  y\nz''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
echo changenr()
3
echo b:changedtick
call R('r !echo ${HOME+set} | wc -c')
call R('r !printf ''a\n\nb\n\n''')
call S()
set report=100
echo changenr()
call R('r !printf ''no eol''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
set report=0
echo getline('.')
call R('r !printf ''\ttab\n''')
call S()
set ff=dos
echo getline('.')
call R('r !echo ${HOME+set} | wc -c')
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ${HOME+set} | wc -c')
undo
call R('r !printf ''a\0b\n''')
echo line('$')
call R('r !echo a | tr a b')
call R('1,3r !echo rng')
echo undotree().seq_cur
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set ff=unix
echo line('.') col('.')
call R('r !printf ''x\r\ny\r\n''')
echo undotree().seq_cur
set ff=unix
echo line('.') col('.')
set report=0
call R('r !echo #')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
echo undotree().seq_cur
call R('redo')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !!')
undo
call R('r !echo %')
call R('undojoin | r !echo uj')
call R('r !printf ''a\0b\n''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! G
echo b:changedtick
normal! u
echo getpos("'a")[1:2]
call R('r !echo #')
echo getpos("'a")[1:2]
3
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo #')
call R('r !exit 3')
undo
echo getpos("'a")[1:2]
call R('r !echo %')
echo undotree().seq_cur
call R('r !echo out; echo err >&2')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo one && !')
set nomodified
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo undotree().seq_cur
normal! G
call R('r !echo a\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
call R('r !false')
echo line('$')
call R('r !printf ''''')
call R('r! ')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
call R('r !printf ''a\0b\n''')
call R('r !echo out; echo err >&2')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
call R('r !printf ''a\0b\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ${HOME+set} | wc -c')
echo line('.') col('.')
call R('undojoin | r !echo uj')
echo getpos("'a")[1:2]
call R('r !echo hi')
echo b:changedtick
set ff=dos
echo line('.') col('.')
undo
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! echo hi')
echo b:changedtick
call R('r !printf ''x\ny\nz\nw\nv''')
echo undotree().seq_cur
call R('r !echo %')
call R('r !echo one && !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo undotree().seq_cur
call R('r !echo %:t')
echo getline('.')
call R('r !printf ''\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
call R('r !echo #')
normal! G
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
call R('r !echo x ! y')
echo v:shell_error
call R('r !printf ''\ttab\n''')
echo changenr()
call R('r !printf ''x\r\ny\r\n''')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=dos
call R('r !printf ''\n''')
echo b:changedtick
call R('r !printf ''x\r\ny\r\n''')
call S()
call R('r !echo a\\!b')
call R('r !echo a\!b')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
echo line('$')
call R('r !echo prev')
echo getline('.')
normal! u
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo \%')
echo line('$')
set report=0
echo line('$')
call R('r ! !')
set nomodified
call R('r !echo one && !')
echo line('$')
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
enew
call R('1,3r !echo rng')
echo getline('.')
call R('r !echo a\!b')
echo getpos("'a")[1:2]
call R('r !printf ''''')
echo undotree().seq_cur
call R('r!echo hi')
echo getpos("'a")[1:2]
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
echo b:changedtick
call R('r !echo \%')
echo line('.') col('.')
enew
call R('r !false')
echo v:shell_error
call R('r !printf ''\n''')
echo line('$')
set ff=dos
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
echo changenr()
buffer 1
echo line('.') col('.')
call R('r !echo a\!b')
undo
call R('undojoin | r !echo uj')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\n\nb\n\n''')
echo undotree().seq_cur
enew
echo getpos("'a")[1:2]
call R('r !echo x ! y')
echo undotree().seq_cur
set report=100
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
echo line('.') col('.')
normal! G
call R('r !echo %')
call R('$r !echo end')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('0r !echo top')
echo line('.') col('.')
call R('r! ')
normal! u
call R('redo')
call R('r !echo one && !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
echo getline('.')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('$r !echo end')
call R('r! echo hi')
echo v:shell_error
3
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo v:shell_error
enew
call R('r !echo hi')
echo getpos("'a")[1:2]
normal! gg
call R('r !printf ''x\r\ny\r\n''')
echo getpos("'a")[1:2]
mark a
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('keepjumps r !echo kj')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo undotree().seq_cur
call R('r !echo \%')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo b:changedtick
set shell=/bin/sh
call R('silent r !echo quiet')
set report=100
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
echo getline('.')
call R('redo')
echo getpos("'a")[1:2]
call R('2r !printf ''x\n  y\nz''')
call S()
call R('2r !printf ''x\n  y\nz''')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

enew
echo getpos("'a")[1:2]
call R('r !printf ''x\ny\nz\nw\nv''')
call R('r!echo hi')
echo v:shell_error
call R('0r !echo top')
call R('r !printf ''\ttab\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
echo line('$')
normal! u
echo v:shell_error
call R('r !echo #')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
call R('redo')
echo v:shell_error
call R('r !echo ''%''')
echo getpos("'a")[1:2]
normal! 3G
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('silent r !echo quiet')
echo changenr()
3
echo line('.') col('.')
call R('r !printf ''x\ny\nz\nw\nv''')
echo getline('.')
call R('r !false')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! G
call R('r !echo hi')
echo b:changedtick
enew
mark a
echo line('$')
call R('r !echo ${HOME+set} | wc -c')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo v:shell_error
set ff=unix
call R('r !printf ''a\n\nb\n\n''')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
echo b:changedtick
normal! gg
echo line('$')
buffer 1
echo getpos("'a")[1:2]
call R('r !echo a\\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! gg
echo getline('.')
call R('1,3r !echo rng')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo one && !')
echo changenr()
set nomodified
call R('r! echo hi')
call S()
call R('keepjumps r !echo kj')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a | tr a b')
call R('redo')
echo b:changedtick
call R('r !exit 3')
echo b:changedtick
call R('$r !echo end')
call R('redo')
echo changenr()
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
set nomodified
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ${HOME+set} | wc -c')
echo v:shell_error
call R('r !echo out; echo err >&2')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('keepjumps r !echo kj')
echo line('.') col('.')
call R('redo')
echo line('$')
call R('2r !printf ''x\n  y\nz''')
call R('0r !echo top')
normal! 3G
echo v:shell_error
set report=0
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !seq 1 20')
call S()
enew
echo changenr()
call R('r !exit 3')
call R('r !printf ''   ind\n''')
echo undotree().seq_cur
call R('r! ')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('2r !printf ''x\n  y\nz''')
echo getline('.')
call R('r !printf ''\n''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r!echo hi')
echo getpos("'a")[1:2]
call R('r !printf ''x\r\ny\r\n''')
echo v:shell_error
call R('silent r !echo quiet')
set nomodified
echo b:changedtick
undo
echo changenr()
call R('r !echo \%')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('2r !printf ''x\n  y\nz''')
call R('r !!')
call R('r !echo a\\!b')
echo undotree().seq_cur
call R('2r !printf ''x\n  y\nz''')
echo line('.') col('.')
set report=100
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('0r !echo top')
echo changenr()
call R('0r !echo top')
set report=0
echo getpos("'a")[1:2]
enew
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
call R('r !echo \%')
echo b:changedtick
normal! 3G
call R('r !printf ''no eol''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
set report=0
set nomodified
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !echo ''%''')
echo getpos("'a")[1:2]
call R('$r !echo end')
echo getline('.')
call R('r !!')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! echo hi')
echo undotree().seq_cur
call R('r!echo hi')
call S()
call R('r !printf ''no eol''')
call R('r !printf ''\ttab\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r!echo hi')
echo v:shell_error
call R('r !printf ''no eol''')
echo getpos("'a")[1:2]
call R('r !echo #')
echo getline('.')
set nomodified
call R('r ! !')
echo getline('.')
call R('r !printf ''   ind\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

$
set report=0
echo getpos("'a")[1:2]
call R('r !echo a\\!b')
echo changenr()
call R('r !echo ${HOME+set} | wc -c')
echo getline('.')
call R('r !seq 1 20')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
call R('r !printf ''\n''')
echo getline('.')
normal! u
normal! gg
call S()
call R('r! echo hi')
call R('r !echo prev')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ${HOME+set} | wc -c')
echo b:changedtick
normal! u
echo undotree().seq_cur
call R('silent r !echo quiet')
echo changenr()
call R('r !echo %:t')
echo changenr()
normal! u
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''''')
echo getpos("'a")[1:2]
call R('r !printf ''a\n\nb\n\n''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
echo getline('.')
call R('r !echo a | tr a b')
echo b:changedtick
buffer 1
set report=0
call R('r !echo a\\!b')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''''')
echo changenr()
call R('r !echo ''%''')
call R('r !printf ''x\ny\nz\nw\nv''')
echo getline('.')
normal! u
echo getpos("'a")[1:2]
normal! gg
echo b:changedtick
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
call R('r !seq 1 20')
normal! u
echo undotree().seq_cur
normal! G
echo getline('.')
set report=100
call S()
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo one && !')
call S()
call R('2r !printf ''x\n  y\nz''')
call R('r !printf ''''')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
echo changenr()
call R('$r !echo end')
echo line('.') col('.')
normal! G
call R('r !echo a\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''''')
echo line('$')
call R('silent r !echo quiet')
echo line('.') col('.')
call R('r !echo prev')
echo undotree().seq_cur
call R('r !printf ''\ttab\n''')
call S()
normal! G
echo getline('.')
$
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
call R('r !echo a\\!b')
echo line('.') col('.')
set shell=/bin/sh
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call R('r !echo %:t')
echo line('.') col('.')
call R('r !')
echo b:changedtick
set report=100
buffer 1
call R('$r !echo end')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! ')
call R('keepjumps r !echo kj')
echo undotree().seq_cur
set nomodified
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
echo changenr()
call R('r !echo a\!b')
echo line('.') col('.')
call R('r !printf ''\n''')
call R('r !echo %')
call S()
call R('r !printf ''a\n\nb\n\n''')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo changenr()
call R('r !echo a\\!b')
echo getpos("'a")[1:2]
set nomodified
echo line('$')
call R('r !printf ''no eol''')
call R('$r !echo end')
echo line('$')
normal! 3G
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
set shell=/bin/sh
echo changenr()
normal! gg
echo line('.') col('.')
call R('r !echo %')
echo line('.') col('.')
call R('keepjumps r !echo kj')
3
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
set ff=unix
echo line('.') col('.')
normal! u
echo changenr()
call R('r !echo a\\!b')
echo line('$')
buffer 1
3
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a | tr a b')
call R('r !echo ${HOME+set} | wc -c')
echo line('.') col('.')
call R('r !printf ''\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! gg
echo v:shell_error
call R('r !echo %')
call R('$r !echo end')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
call R('r !echo #')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
echo getline('.')
call R('r !echo one && !')
normal! 3G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo v:shell_error
call R('r !echo %')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('silent r !echo quiet')
echo changenr()
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! G
call R('r !printf ''a\n\nb\n\n''')
echo line('.') col('.')
call R('r !echo \%')
echo getline('.')
call R('r !echo x ! y')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('2r !printf ''x\n  y\nz''')
echo getline('.')
set report=100
echo getline('.')
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
echo v:shell_error
set ff=unix
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !false')
call R('r !seq 1 20')
echo undotree().seq_cur
call R('2r !printf ''x\n  y\nz''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getline('.')
call R('r !echo a | tr a b')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
call S()
call R('r !')
echo v:shell_error
set report=100
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
call R('r !echo hi')
$
echo getpos("'a")[1:2]
call R('r !printf ''a\n\nb\n\n''')
echo changenr()
call R('r !printf ''\ttab\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %:t')
echo v:shell_error
call R('r !false')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo one && !')
echo line('.') col('.')
2,3d
echo line('$')
call R('$r !echo end')
echo v:shell_error
call R('r! echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
3
call R('r !echo a\\!b')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo getpos("'a")[1:2]
call R('r !printf ''''')
echo getline('.')
set report=100
echo b:changedtick
call R('r !printf ''no eol''')
call R('r !echo %:t')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo one && !')
echo undotree().seq_cur
call R('2r !printf ''x\n  y\nz''')
echo line('.') col('.')
normal! 3G
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
echo line('$')
set ff=unix
echo getline('.')
call R('r !!')
call S()
set nomodified
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! G
call R('r !echo hi')
echo changenr()
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo changenr()
set report=0
echo undotree().seq_cur
call R('r !echo prev')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
echo b:changedtick
call R('r !seq 1 20')
echo line('.') col('.')
normal! ma
call R('keepjumps r !echo kj')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\!b')
call R('undojoin | r !echo uj')
call R('$r !echo end')
call R('0r !echo top')
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! ma
echo undotree().seq_cur
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ${HOME+set} | wc -c')
echo line('$')
call R('r !echo hi')
echo changenr()
call R('keepjumps r !echo kj')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo getline('.')
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
echo getline('.')
3
echo b:changedtick
set shell=/bin/sh
echo b:changedtick
call R('r !echo ''%''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
call R('r !seq 1 20')
set shell=/bin/sh
echo getline('.')
call R('keepjumps r !echo kj')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('1,3r !echo rng')
call S()
undo
call R('r !printf ''x\r\ny\r\n''')
normal! 3G
echo v:shell_error
call R('1,3r !echo rng')
echo undotree().seq_cur
call R('r !printf ''''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo line('.') col('.')
set nomodified
call R('2r !printf ''x\n  y\nz''')
echo line('$')
call R('r !echo a\!b')
buffer 1
echo line('.') col('.')
normal! 3G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo b:changedtick
call R('r !!')
echo b:changedtick
call R('r !echo hi')
call R('r !echo a\\!b')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
echo changenr()
call R('r !!')
echo changenr()
call R('r !echo ${HOME+set} | wc -c')
echo getpos("'a")[1:2]
call R('2r !printf ''x\n  y\nz''')
call R('r !seq 1 20')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
echo line('$')
call R('r !echo out; echo err >&2')
call R('r !seq 1 20')
call R('r !echo #')
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
call R('r !')
echo getline('.')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo b:changedtick
set shell=/bin/sh
echo line('.') col('.')
call R('r !false')
echo getpos("'a")[1:2]
set ff=dos
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\r\ny\r\n''')
normal! 3G
echo line('.') col('.')
undo
call R('r !echo %')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !exit 3')
echo undotree().seq_cur
call R('r !echo ''%''')
echo getpos("'a")[1:2]
set nomodified
call R('r !printf ''x\ny\nz\nw\nv''')
echo getpos("'a")[1:2]
enew
echo line('.') col('.')
call R('r !echo one && !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=unix
echo line('.') col('.')
call R('r !echo a\!b')
call S()
call R('r !printf ''x\ny\nz\nw\nv''')
buffer 1
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! ')
echo undotree().seq_cur
call R('r !echo one && !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\\!b')
call R('$r !echo end')
echo line('.') col('.')
call R('r !echo out; echo err >&2')
call R('1,3r !echo rng')
call R('r !printf ''x\ny\nz\nw\nv''')
echo undotree().seq_cur
call R('r !echo ''%''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo \%')
echo v:shell_error
call R('r! echo hi')
echo undotree().seq_cur
mark a
echo getline('.')
mark a
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''no eol''')
echo line('$')
call R('r !echo a\!b')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo one && !')
echo b:changedtick
call R('r !echo ${HOME+set} | wc -c')
echo line('.') col('.')
call R('r !printf ''no eol''')
echo line('$')
undo
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !seq 1 20')
call R('r !printf ''no eol''')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
set ff=dos
set report=100
call R('r !printf ''x\ny\nz\nw\nv''')
echo b:changedtick
call R('r !printf ''   ind\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo changenr()
$
echo line('$')
call R('r !printf ''   ind\n''')
set ff=unix
mark a
call R('r !printf ''\n''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('silent r !echo quiet')
echo v:shell_error
call R('r !echo %:t')
call R('r !printf ''no eol''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo hi')
echo getline('.')
call R('r !echo a\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! G
echo line('$')
call R('r !echo %')
call R('silent r !echo quiet')
call S()
call R('r !echo out; echo err >&2')
call S()
call R('r !echo x ! y')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
echo changenr()
call R('r !echo x ! y')
echo line('.') col('.')
3
echo getline('.')
set ff=dos
echo v:shell_error
normal! 3G
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! 3G
call S()
call R('r !')
call R('undojoin | r !echo uj')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''\ttab\n''')
echo changenr()
3
echo undotree().seq_cur
call R('r !printf ''\n''')
echo line('$')
set report=0
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

buffer 1
call S()
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
call R('r !printf ''x\ny\nz\nw\nv''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
echo line('.') col('.')
call R('r!echo hi')
undo
call R('r !printf ''''')
echo changenr()
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo line('.') col('.')
undo
echo line('.') col('.')
call R('r !echo x ! y')
echo line('.') col('.')
call R('r !exit 3')
call S()
call R('r! echo hi')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
call R('r !echo a | tr a b')
echo line('.') col('.')
buffer 1
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
echo line('$')
call R('r !printf ''a\n\nb\n\n''')
call S()
call R('r ! !')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
echo changenr()
mark a
echo v:shell_error
normal! u
normal! G
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !false')
echo b:changedtick
call R('redo')
2,3d
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %:t')
call R('redo')
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !exit 3')
echo getline('.')
call R('redo')
echo line('.') col('.')
3
echo undotree().seq_cur
call R('r !echo ${HOME+set} | wc -c')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
call R('2r !printf ''x\n  y\nz''')
echo getpos("'a")[1:2]
call R('r !echo hi')
set nomodified
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
call R('r !seq 1 20')
call R('r !echo %')
call R('r !echo x ! y')
echo v:shell_error
call R('r !printf ''\ttab\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
echo undotree().seq_cur
call R('$r !echo end')
call R('r !printf ''a\0b\n''')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('2r !printf ''x\n  y\nz''')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\!b')
2,3d
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

$
mark a
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! echo hi')
echo line('$')
call R('r !')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r ! !')
call R('keepjumps r !echo kj')
echo undotree().seq_cur
call R('r !echo prev')
set shell=/bin/sh
echo b:changedtick
call R('$r !echo end')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo getpos("'a")[1:2]
call R('r !printf ''   ind\n''')
call R('2r !printf ''x\n  y\nz''')
set ff=unix
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\\!b')
echo line('$')
call R('r !echo a\\!b')
echo line('$')
undo
call R('0r !echo top')
echo b:changedtick
call R('r !echo a\!b')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo #')
echo line('.') col('.')
set ff=dos
echo line('$')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r !printf ''''')
normal! ma
echo getline('.')
call R('$r !echo end')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set report=0
echo line('.') col('.')
call R('r !exit 3')
echo getline('.')
set nomodified
echo line('.') col('.')
call R('undojoin | r !echo uj')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
call R('r !echo one && !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\ttab\n''')
call R('r! echo hi')
echo b:changedtick
call R('r !echo out; echo err >&2')
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
set shell=/bin/sh
echo line('$')
set ff=dos
echo getpos("'a")[1:2]
call R('r !printf ''a\0b\n''')
set ff=dos
call R('1,3r !echo rng')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
mark a
call R('r !printf ''   ind\n''')
call R('r !echo ''%''')
echo line('$')
call R('r !!')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo #')
echo getline('.')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo v:shell_error
call R('r !echo a\\!b')
echo getline('.')
call R('r !printf ''\ttab\n''')
call R('silent r !echo quiet')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! echo hi')
echo changenr()
normal! G
echo line('$')
enew
echo undotree().seq_cur
call R('r!echo hi')
2,3d
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
call R('r !echo out; echo err >&2')
call R('r !echo hi')
echo line('$')
call R('r! echo hi')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! echo hi')
call R('r !echo %')
call R('r! ')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo changenr()
call R('r !printf ''x\ny\nz\nw\nv''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo line('.') col('.')
call R('r !printf ''   ind\n''')
echo getpos("'a")[1:2]
set report=0
echo v:shell_error
call R('r !echo out; echo err >&2')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo changenr()
set nomodified
set shell=/bin/sh
echo b:changedtick
call R('r !printf ''a\0b\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
$
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
echo line('.') col('.')
call R('r !echo one && !')
echo b:changedtick
call R('r !echo hi')
echo line('.') col('.')
3
echo changenr()
call R('r !echo a\\!b')
echo line('$')
call R('r !echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
call R('silent r !echo quiet')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''   ind\n''')
echo b:changedtick
call R('r !seq 1 20')
call S()
call R('undojoin | r !echo uj')
echo changenr()
mark a
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! ')
echo v:shell_error
normal! G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo one && !')
call R('r !printf ''no eol''')
echo getline('.')
call R('1,3r !echo rng')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
call R('r !printf ''\n''')
echo line('$')
call R('r !printf ''   ind\n''')
echo b:changedtick
call R('2r !printf ''x\n  y\nz''')
echo line('$')
set report=100
echo line('.') col('.')
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('keepjumps r !echo kj')
echo undotree().seq_cur
set shell=/bin/sh
call S()
call R('r !echo \%')
echo getline('.')
normal! 3G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
set ff=dos
normal! 3G
echo changenr()
call R('r !seq 1 20')
echo changenr()
3
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
call S()
call R('r !false')
echo getline('.')
call R('r ! !')
echo b:changedtick
call R('2r !printf ''x\n  y\nz''')
call R('r !echo a\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo changenr()
call R('r ! !')
call R('r !echo ''%''')
echo b:changedtick
call R('$r !echo end')
echo line('$')
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
call R('r !echo x ! y')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''\n''')
echo undotree().seq_cur
2,3d
call R('r !echo %')
echo getline('.')
call R('r !echo %:t')
echo getline('.')
normal! ma
echo changenr()
call R('keepjumps r !echo kj')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! G
echo changenr()
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo undotree().seq_cur
set ff=dos
$
call R('r !printf ''a\0b\n''')
call R('r !seq 1 20')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo changenr()
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
normal! 3G
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo hi')
echo getline('.')
call R('1,3r !echo rng')
set shell=/bin/sh
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !seq 1 20')
call R('1,3r !echo rng')
call R('r !echo %')
call R('r !printf ''\ttab\n''')
echo undotree().seq_cur
call R('r !printf ''   ind\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
echo getline('.')
call R('r !printf ''x\r\ny\r\n''')
echo undotree().seq_cur
call R('r !echo a\\!b')
echo getpos("'a")[1:2]
call R('r !echo hi')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo b:changedtick
call R('r ! !')
call R('r! ')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !seq 1 20')
call R('keepjumps r !echo kj')
echo line('$')
call R('r! ')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %:t')
echo getpos("'a")[1:2]
call R('1,3r !echo rng')
call R('r !echo prev')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
echo b:changedtick
call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !printf ''a\0b\n''')
echo undotree().seq_cur
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
set ff=unix
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
echo changenr()
call R('r !echo a\\!b')
echo getline('.')
call R('r! echo hi')
echo v:shell_error
call R('r !echo ''%''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
echo line('.') col('.')
set report=100
echo getpos("'a")[1:2]
call R('r !echo a\!b')
echo getline('.')
mark a
call R('r !printf ''   ind\n''')
echo undotree().seq_cur
set ff=unix
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''\ttab\n''')
call R('r !echo hi')
echo b:changedtick
3
call R('r !printf ''a\0b\n''')
echo undotree().seq_cur
2,3d
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\ny\nz\nw\nv''')
echo undotree().seq_cur
call R('r !printf ''''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('silent r !echo quiet')
echo changenr()
call R('r !printf ''a\n\nb\n\n''')
call R('r!echo hi')
echo v:shell_error
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo line('$')
call R('r !echo %')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !!')
echo line('$')
call R('r !printf ''a\0b\n''')
echo b:changedtick
call R('2r !printf ''x\n  y\nz''')
call R('undojoin | r !echo uj')
echo v:shell_error
call R('r! echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! ma
echo getline('.')
call R('0r !echo top')
echo undotree().seq_cur
set shell=/bin/sh
call R('r !printf ''a\n\nb\n\n''')
echo changenr()
normal! gg
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
echo line('$')
call R('keepjumps r !echo kj')
call R('r !printf ''no eol''')
echo getline('.')
set ff=unix
echo line('.') col('.')
enew
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
call R('r !echo %:t')
normal! ma
call R('r !echo prev')
echo b:changedtick
normal! G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! gg
echo getpos("'a")[1:2]
call R('r !echo %:t')
echo getline('.')
set ff=dos
echo undotree().seq_cur
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r! ')
call S()
call R('r !echo %')
call R('r !printf ''x\ny\nz\nw\nv''')
mark a
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''''')
normal! G
call R('r !printf ''\ttab\n''')
call R('r !echo %:t')
echo line('.') col('.')
call R('keepjumps r !echo kj')
echo getpos("'a")[1:2]
call R('r! ')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
call R('r !echo a\!b')
echo getline('.')
call R('r! ')
normal! ma
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
echo line('$')
call R('r !echo #')
call R('2r !printf ''x\n  y\nz''')
echo getpos("'a")[1:2]
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
$
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
call R('r !seq 1 20')
call R('r ! !')
call R('r !printf ''''')
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !false')
echo getline('.')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getpos("'a")[1:2]
undo
call S()
set ff=dos
echo undotree().seq_cur
call R('r !echo #')
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo getline('.')
undo
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call R('r !printf ''''')
echo getline('.')
call R('r !printf ''no eol''')
call R('r !printf ''a\0b\n''')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\\!b')
call R('r !echo a\\!b')
echo b:changedtick
normal! G
echo undotree().seq_cur
2,3d
call R('r !!')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('2r !printf ''x\n  y\nz''')
echo v:shell_error
normal! 3G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''no eol''')
echo v:shell_error
call R('r! echo hi')
echo getpos("'a")[1:2]
call R('r !echo a\\!b')
call R('keepjumps r !echo kj')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo line('.') col('.')
call R('r !printf ''x\r\ny\r\n''')
echo line('.') col('.')
call R('r !echo #')
echo changenr()
$
echo line('.') col('.')
call R('r !printf ''no eol''')
echo line('.') col('.')
call R('r !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call S()
call R('r !printf ''x\ny\nz\nw\nv''')
echo changenr()
call R('undojoin | r !echo uj')
normal! G
echo v:shell_error
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! ')
echo line('$')
call R('r !printf ''\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
echo v:shell_error
call R('r !printf ''   ind\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
echo getline('.')
call R('r !echo #')
echo line('$')
normal! 3G
echo v:shell_error
normal! u
echo getpos("'a")[1:2]
call R('r !printf ''a\0b\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('1,3r !echo rng')
call R('r!echo hi')
3
enew
echo undotree().seq_cur
call R('r !seq 1 20')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
normal! 3G
echo line('.') col('.')
call R('r !echo %')
echo line('.') col('.')
call R('1,3r !echo rng')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! gg
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

$
call R('r !echo ''%''')
echo getpos("'a")[1:2]
call R('r !false')
call R('r !false')
echo b:changedtick
call R('r ! !')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
echo getpos("'a")[1:2]
call R('r !printf ''no eol''')
echo getline('.')
call R('r !echo hi')
echo changenr()
call R('0r !echo top')
normal! gg
echo b:changedtick
call R('r !printf ''x\r\ny\r\n''')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo \%')
echo getpos("'a")[1:2]
call R('r !exit 3')
echo undotree().seq_cur
call R('r! echo hi')
call R('keepjumps r !echo kj')
call S()
call R('keepjumps r !echo kj')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\0b\n''')
set shell=/bin/sh
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

buffer 1
echo line('$')
set ff=dos
echo changenr()
call R('r !echo ''%''')
call S()
$
echo changenr()
call R('r !printf ''a\0b\n''')
echo changenr()
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ${HOME+set} | wc -c')
echo changenr()
call R('r !false')
call R('r !exit 3')
call R('1,3r !echo rng')
call R('r !echo ''%''')
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! ma
echo changenr()
call R('r !echo hi')
echo undotree().seq_cur
3
echo getline('.')
call R('r !printf ''a\n\nb\n\n''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %')
echo getpos("'a")[1:2]
call R('r !!')
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! G
call R('r !exit 3')
set nomodified
echo changenr()
set report=100
echo getline('.')
normal! gg
call R('r !echo \%')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
call R('$r !echo end')
echo getline('.')
call R('r !!')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
echo line('$')
set ff=dos
call R('r! ')
set ff=unix
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
echo b:changedtick
set shell=/bin/sh
call R('r !echo %:t')
call R('r !false')
call R('r !printf ''\ttab\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
echo changenr()
call R('r !echo %:t')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
call R('r !echo a\\!b')
normal! gg
call R('1,3r !echo rng')
set report=0
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
call R('r !echo \%')
echo b:changedtick
set shell=/bin/sh
call R('r !printf ''x\r\ny\r\n''')
call R('r !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
echo line('.') col('.')
call R('r !echo %:t')
echo getpos("'a")[1:2]
call R('r !echo \%')
call R('r !false')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !!')
echo line('.') col('.')
call R('r !false')
echo getpos("'a")[1:2]
call R('r !printf ''''')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

enew
echo b:changedtick
call R('r !printf ''   ind\n''')
echo v:shell_error
call R('r !echo one && !')
echo line('$')
call R('r !printf ''\ttab\n''')
echo line('.') col('.')
call R('r !printf ''no eol''')
echo getpos("'a")[1:2]
set report=0
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo getline('.')
call R('r !echo ${HOME+set} | wc -c')
echo v:shell_error
call R('r !printf ''\n''')
echo getpos("'a")[1:2]
call R('2r !printf ''x\n  y\nz''')
echo getline('.')
normal! G
echo line('.') col('.')
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
buffer 1
call R('r !printf ''\n''')
echo undotree().seq_cur
enew
echo getline('.')
call R('r!echo hi')
echo line('$')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo line('$')
call R('r !printf ''x\r\ny\r\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %')
echo line('$')
call R('r !echo \%')
echo getline('.')
call R('r !printf ''a\0b\n''')
echo getpos("'a")[1:2]
enew
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
echo b:changedtick
call R('r !echo prev')
call R('r !exit 3')
call R('r !printf ''a\n\nb\n\n''')
call R('r !exit 3')
echo line('$')
call R('r !printf ''   ind\n''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r! echo hi')
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
echo b:changedtick
normal! ma
echo v:shell_error
call R('r !printf ''''')
call R('r !printf ''\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
call R('r !!')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

buffer 1
echo line('$')
normal! ma
echo getline('.')
call R('$r !echo end')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !false')
normal! ma
echo line('$')
call R('$r !echo end')
echo b:changedtick
call R('redo')
echo getline('.')
call R('2r !printf ''x\n  y\nz''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=unix
echo changenr()
normal! ma
set report=0
call R('r !printf ''a\0b\n''')
echo line('$')
call R('$r !echo end')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a\\!b')
call S()
set report=100
call R('r!echo hi')
normal! u
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''   ind\n''')
echo changenr()
call R('r !echo ${HOME+set} | wc -c')
echo undotree().seq_cur
set ff=unix
normal! u
call R('r !echo prev')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
echo getpos("'a")[1:2]
call R('keepjumps r !echo kj')
mark a
call R('r !printf ''x\r\ny\r\n''')
echo line('.') col('.')
call R('r !echo a\\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
call R('r !printf ''a\n\nb\n\n''')
echo getpos("'a")[1:2]
call R('r !!')
echo getpos("'a")[1:2]
call R('r !false')
call R('r !echo ''%''')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
enew
echo getpos("'a")[1:2]
call R('r !echo a\\!b')
echo getpos("'a")[1:2]
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r !echo %')
set ff=dos
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''no eol''')
echo v:shell_error
normal! gg
echo getline('.')
call R('redo')
call R('r !echo a\!b')
call S()
normal! G
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=unix
call R('r !')
$
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
echo getpos("'a")[1:2]
call R('r !echo a | tr a b')
call R('r! echo hi')
echo b:changedtick
enew
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
call S()
call R('r! echo hi')
echo v:shell_error
call R('r !seq 1 20')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
echo v:shell_error
mark a
echo b:changedtick
set nomodified
call R('r !echo out; echo err >&2')
echo undotree().seq_cur
call R('r !echo #')
$
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !!')
echo undotree().seq_cur
call R('r !echo a\!b')
set nomodified
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !seq 1 20')
call R('r !exit 3')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo prev')
echo line('$')
call R('redo')
echo line('$')
set report=0
echo getline('.')
call R('r! ')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
call R('r !echo x ! y')
echo getpos("'a")[1:2]
call R('r !echo x ! y')
call R('silent r !echo quiet')
echo getline('.')
call R('r !printf ''\n''')
call R('r !printf ''x\r\ny\r\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
echo b:changedtick
call R('r !printf ''x\r\ny\r\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo changenr()
call R('r !false')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo out; echo err >&2')
call R('r! ')
echo getpos("'a")[1:2]
set shell=/bin/sh
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo #')
echo getline('.')
call R('redo')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a | tr a b')
echo changenr()
set report=0
mark a
call S()
call R('r !echo ${HOME+set} | wc -c')
echo v:shell_error
call R('redo')
echo line('.') col('.')
call R('r !printf ''a\n\nb\n\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
set ff=unix
echo v:shell_error
call R('r !')
echo line('$')
call R('r !printf ''a\n\nb\n\n''')
echo line('$')
normal! 3G
call R('r !echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call R('r !echo \%')
echo line('.') col('.')
call R('0r !echo top')
echo undotree().seq_cur
$
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo getpos("'a")[1:2]
call R('r !printf ''a\0b\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo changenr()
call R('r !echo prev')
echo getpos("'a")[1:2]
$
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo b:changedtick
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''''')
call S()
call R('r !printf ''''')
call S()
call R('r!echo hi')
echo getline('.')
normal! ma
echo getpos("'a")[1:2]
call R('r !echo #')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo out; echo err >&2')
call R('r !false')
call R('r !false')
echo b:changedtick
call R('r !echo a\\!b')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo b:changedtick
set report=100
echo changenr()
$
call R('r ! !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !false')
call S()
call R('r !echo a\!b')
echo undotree().seq_cur
call R('r !printf ''a\0b\n''')
echo line('$')
call R('r !printf ''\n''')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo undotree().seq_cur
call R('r !printf ''\ttab\n''')
echo b:changedtick
call R('r !echo #')
set ff=dos
echo line('$')
normal! G
call S()
call R('r! echo hi')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=dos
echo b:changedtick
call R('r !false')
echo getline('.')
call R('r !printf ''\ttab\n''')
call R('r !false')
echo getline('.')
call R('r !echo ${HOME+set} | wc -c')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! gg
call S()
call R('r !echo \%')
echo undotree().seq_cur
normal! gg
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set ff=unix
call S()
call R('keepjumps r !echo kj')
call S()
call R('r !false')
call R('r !printf ''a\0b\n''')
echo getpos("'a")[1:2]
undo
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !printf ''a\0b\n''')
echo changenr()
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
set shell=/bin/sh
set report=0
echo line('$')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo line('.') col('.')
call R('r! echo hi')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
2,3d
echo line('$')
call R('1,3r !echo rng')
echo changenr()
normal! gg
call R('undojoin | r !echo uj')
echo getline('.')
call R('r !false')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
echo changenr()
normal! 3G
call R('$r !echo end')
call R('r !printf ''\ttab\n''')
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a | tr a b')
echo line('$')
set nomodified
call R('r !printf ''\ttab\n''')
echo b:changedtick
call R('r !echo a\\!b')
normal! 3G
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
2,3d
call R('r !printf ''no eol''')
echo undotree().seq_cur
call R('r !printf ''\n''')
echo getline('.')
call R('keepjumps r !echo kj')
call S()
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
set shell=/bin/sh
set nomodified
echo b:changedtick
call R('keepjumps r !echo kj')
call S()
set ff=unix
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
echo line('$')
call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !echo \%')
call R('r !echo one && !')
call R('r !echo ${HOME+set} | wc -c')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo getpos("'a")[1:2]
call R('r !exit 3')
call R('keepjumps r !echo kj')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
echo getline('.')
call R('r !echo ''%''')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
buffer 1
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
call S()
3
call R('r !echo #')
echo undotree().seq_cur
call R('silent r !echo quiet')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo one && !')
echo changenr()
mark a
echo v:shell_error
call R('r !exit 3')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! echo hi')
echo line('.') col('.')
call R('1,3r !echo rng')
buffer 1
echo line('.') col('.')
call R('r !printf ''no eol''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
echo changenr()
normal! u
call S()
$
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo \%')
call S()
call R('r !echo x ! y')
echo line('.') col('.')
normal! 3G
call R('r !echo a\!b')
$
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo line('$')
call R('r !printf ''\ttab\n''')
echo undotree().seq_cur
call R('r !echo ''%''')
echo undotree().seq_cur
call R('r !echo %')
set nomodified
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo prev')
call R('redo')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo getline('.')
call R('r !echo x ! y')
echo line('.') col('.')
call R('r !echo a | tr a b')
call R('r !echo a\!b')
call S()
call R('r !echo a | tr a b')
enew
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo x ! y')
call R('r !echo \%')
call S()
normal! gg
echo undotree().seq_cur
normal! 3G
echo undotree().seq_cur
call R('r !echo one && !')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo b:changedtick
call R('r !')
call R('r !echo ${HOME+set} | wc -c')
call R('r !printf ''''')
echo line('$')
call R('r !echo a\\!b')
call R('keepjumps r !echo kj')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\0b\n''')
echo getpos("'a")[1:2]
call R('1,3r !echo rng')
set report=0
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=dos
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
echo b:changedtick
call R('r !echo a\\!b')
call R('keepjumps r !echo kj')
call R('r !echo one && !')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !exit 3')
call R('r! echo hi')
echo v:shell_error
normal! gg
call R('r !echo ${HOME+set} | wc -c')
echo getline('.')
normal! u
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
echo changenr()
enew
echo undotree().seq_cur
call R('r !printf ''a\0b\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r!echo hi')
call R('r !printf ''a\n\nb\n\n''')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
call S()
call R('keepjumps r !echo kj')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r!echo hi')
call R('r !')
echo b:changedtick
call R('r !echo hi')
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo #')
call S()
mark a
call R('r !echo a\\!b')
enew
echo getpos("'a")[1:2]
call R('2r !printf ''x\n  y\nz''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo \%')
normal! ma
call R('redo')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a | tr a b')
echo undotree().seq_cur
call R('redo')
call R('r !echo ''%''')
echo getline('.')
call R('r !echo \%')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !')
call R('r !printf ''a\0b\n''')
call S()
call R('undojoin | r !echo uj')
call R('r !echo ${HOME+set} | wc -c')
call R('undojoin | r !echo uj')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ${HOME+set} | wc -c')
echo line('.') col('.')
call R('$r !echo end')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r!echo hi')
echo line('.') col('.')
call R('r !seq 1 20')
enew
set shell=/bin/sh
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=0
echo getpos("'a")[1:2]
call R('r !echo a | tr a b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo b:changedtick
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getline('.')
normal! 3G
echo undotree().seq_cur
$
normal! u
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
call R('r !echo a\\!b')
echo getpos("'a")[1:2]
$
echo line('$')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! u
echo undotree().seq_cur
undo
echo line('.') col('.')
set nomodified
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo \%')
call S()
call R('r !seq 1 20')
echo line('.') col('.')
call R('r !echo #')
echo getline('.')
call R('r !printf ''x\r\ny\r\n''')
3
call R('2r !printf ''x\n  y\nz''')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call R('keepjumps r !echo kj')
normal! G
call R('r !echo a | tr a b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! G
echo b:changedtick
set nomodified
call R('r !printf ''x\ny\nz\nw\nv''')
buffer 1
call R('r! echo hi')
echo changenr()
call R('r !echo hi')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\0b\n''')
call S()
call R('r !false')
echo b:changedtick
call R('r !printf ''a\n\nb\n\n''')
normal! G
echo line('.') col('.')
call R('r !printf ''a\0b\n''')
echo line('.') col('.')
call R('r! echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! 3G
echo line('.') col('.')
call R('r !printf ''a\0b\n''')
normal! gg
echo changenr()
call R('r !exit 3')
echo undotree().seq_cur
call R('r !echo one && !')
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ${HOME+set} | wc -c')
set ff=dos
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=dos
call R('r! ')
buffer 1
echo line('$')
call R('1,3r !echo rng')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
normal! G
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
echo b:changedtick
call R('2r !printf ''x\n  y\nz''')
call S()
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\n''')
echo line('$')
set ff=unix
call R('r !seq 1 20')
call R('r !echo ${HOME+set} | wc -c')
call R('r !echo hi')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %:t')
echo b:changedtick
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set nomodified
echo v:shell_error
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo b:changedtick
call R('r!echo hi')
undo
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %')
call R('r !echo %')
echo v:shell_error
call R('r !echo \%')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
call R('r !echo out; echo err >&2')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\ttab\n''')
call R('r !echo #')
echo line('.') col('.')
call R('r !echo one && !')
call R('r !!')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\0b\n''')
call R('r !echo a\\!b')
echo line('$')
call R('redo')
echo getpos("'a")[1:2]
3
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo #')
call R('0r !echo top')
echo line('.') col('.')
call R('r !printf ''a\n\nb\n\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('2r !printf ''x\n  y\nz''')
call R('r !!')
normal! 3G
echo b:changedtick
set ff=unix
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r!echo hi')
call R('1,3r !echo rng')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo line('$')
set ff=dos
call S()
set nomodified
call R('redo')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
call R('r !echo ${HOME+set} | wc -c')
call R('r! echo hi')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo line('.') col('.')
call R('r !echo ''%''')
echo changenr()
call R('r !seq 1 20')
echo b:changedtick
set report=0
echo line('.') col('.')
call R('r !!')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
call S()
call R('r !printf ''\n''')
call R('r !echo a | tr a b')
echo b:changedtick
call R('r !echo a\!b')
echo b:changedtick
call R('1,3r !echo rng')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ''%''')
call R('r ! !')
echo line('.') col('.')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=0
call R('r !echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''''')
echo line('.') col('.')
call R('r !echo %:t')
echo undotree().seq_cur
call R('r! echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
call R('r !echo a\!b')
echo b:changedtick
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo out; echo err >&2')
echo getpos("'a")[1:2]
3
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo b:changedtick
call R('r ! !')
echo getpos("'a")[1:2]
2,3d
echo v:shell_error
call R('r !printf ''x\ny\nz\nw\nv''')
set ff=unix
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo line('$')
set report=100
call R('r!echo hi')
call R('r !printf ''a\n\nb\n\n''')
echo getline('.')
call R('r !echo x ! y')
$
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo prev')
enew
echo b:changedtick
call R('r !printf ''a\n\nb\n\n''')
call R('undojoin | r !echo uj')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

3
call S()
call R('r!echo hi')
echo line('.') col('.')
set ff=dos
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
echo changenr()
call R('r !!')
call R('r !echo a | tr a b')
echo getpos("'a")[1:2]
call R('r !echo x ! y')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
echo getpos("'a")[1:2]
call R('r! ')
call R('r !echo %')
echo b:changedtick
enew
call R('r !echo prev')
normal! u
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! ')
echo getline('.')
call R('r !echo ''%''')
call R('r !')
echo line('$')
call R('r !printf ''x\ny\nz\nw\nv''')
echo getline('.')
set shell=/bin/sh
call R('r !printf ''\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
call R('r !echo ''%''')
echo getpos("'a")[1:2]
call R('r !echo x ! y')
set ff=unix
call R('keepjumps r !echo kj')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
echo b:changedtick
call R('r !printf ''x\ny\nz\nw\nv''')
$
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
call R('r !echo %:t')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
buffer 1
echo line('$')
call R('r !printf ''   ind\n''')
3
echo undotree().seq_cur
call R('r !printf ''   ind\n''')
echo getline('.')
call R('r !!')
call R('r !echo x ! y')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=100
call R('r !!')
call R('1,3r !echo rng')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

buffer 1
echo line('.') col('.')
normal! 3G
call R('r !echo #')
call R('r !echo a\\!b')
enew
echo getpos("'a")[1:2]
call R('silent r !echo quiet')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r !echo hi')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\ttab\n''')
echo getpos("'a")[1:2]
call R('r !exit 3')
3
echo v:shell_error
call R('1,3r !echo rng')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo getpos("'a")[1:2]
normal! G
call S()
call R('r !')
echo changenr()
call R('r !printf ''   ind\n''')
echo getline('.')
call R('r !echo prev')
echo line('.') col('.')
call R('r !printf ''x\r\ny\r\n''')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo hi')
3
call R('r !echo a\!b')
call S()
call R('r! echo hi')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo #')
echo undotree().seq_cur
normal! gg
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
call R('r !echo x ! y')
echo getline('.')
call R('r! ')
echo changenr()
call R('r !printf ''a\n\nb\n\n''')
echo v:shell_error
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
echo getpos("'a")[1:2]
call R('r !printf ''x\ny\nz\nw\nv''')
echo line('$')
buffer 1
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('0r !echo top')
call R('r ! !')
normal! u
echo changenr()
call R('$r !echo end')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo changenr()
call R('r !false')
call S()
call R('r !seq 1 20')
echo getpos("'a")[1:2]
call R('r !printf ''   ind\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
set shell=/bin/sh
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! ma
call S()
normal! G
echo getpos("'a")[1:2]
mark a
echo undotree().seq_cur
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set shell=/bin/sh
echo undotree().seq_cur
call R('r !exit 3')
call R('r !echo \%')
echo undotree().seq_cur
call R('r !exit 3')
set nomodified
call S()
buffer 1
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
mark a
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''a\n\nb\n\n''')
call R('r ! !')
echo v:shell_error
call R('keepjumps r !echo kj')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo line('.') col('.')
normal! ma
echo v:shell_error
call R('silent r !echo quiet')
normal! ma
set ff=dos
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\ny\nz\nw\nv''')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo undotree().seq_cur
set ff=dos
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('0r !echo top')
normal! ma
echo line('$')
call R('r! ')
echo line('.') col('.')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('redo')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('2r !printf ''x\n  y\nz''')
call R('r !printf ''''')
echo getline('.')
enew
echo line('$')
call R('keepjumps r !echo kj')
undo
echo getline('.')
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
echo b:changedtick
normal! gg
echo line('.') col('.')
call R('r !exit 3')
echo getline('.')
2,3d
call R('r !echo x ! y')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !seq 1 20')
call R('r !printf ''x\r\ny\r\n''')
call R('1,3r !echo rng')
echo b:changedtick
set ff=dos
undo
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=unix
call S()
call R('r !echo \%')
echo line('.') col('.')
call R('r !printf ''no eol''')
set ff=dos
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=0
echo line('.') col('.')
call R('r! echo hi')
echo getline('.')
call R('r !')
call R('1,3r !echo rng')
echo getpos("'a")[1:2]
call R('r !echo #')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
echo changenr()
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
call R('r !printf ''''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call S()
call R('r !echo prev')
echo v:shell_error
call R('r !echo a | tr a b')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
buffer 1
echo v:shell_error
set report=100
echo line('.') col('.')
set report=0
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\ny\nz\nw\nv''')
echo undotree().seq_cur
normal! 3G
echo line('.') col('.')
call R('r !echo a\!b')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! ')
buffer 1
normal! gg
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo v:shell_error
call R('r !echo #')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\ny\nz\nw\nv''')
call R('undojoin | r !echo uj')
echo line('$')
set shell=/bin/sh
echo getpos("'a")[1:2]
enew
echo undotree().seq_cur
call R('r! echo hi')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
call R('r!echo hi')
echo getline('.')
call R('r !seq 1 20')
echo v:shell_error
set report=100
echo b:changedtick
set nomodified
call R('r !')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

buffer 1
echo b:changedtick
call R('r !printf ''''')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
echo getline('.')
call R('r !echo prev')
call S()
call R('r! ')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo \%')
call R('r !printf ''   ind\n''')
echo line('$')
normal! 3G
echo getpos("'a")[1:2]
set ff=dos
call R('r! echo hi')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
echo v:shell_error
call R('0r !echo top')
echo getpos("'a")[1:2]
call R('2r !printf ''x\n  y\nz''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! ma
call R('2r !printf ''x\n  y\nz''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
call R('r !echo \%')
echo v:shell_error
call R('r !seq 1 20')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

enew
call R('r !seq 1 20')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
echo line('$')
call R('r !printf ''x\r\ny\r\n''')
echo line('.') col('.')
3
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
mark a
call R('r! ')
echo undotree().seq_cur
set nomodified
call R('r !echo a\\!b')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('2r !printf ''x\n  y\nz''')
echo undotree().seq_cur
call R('1,3r !echo rng')
echo line('.') col('.')
call R('1,3r !echo rng')
call R('r !printf ''''')
echo undotree().seq_cur
call R('r !false')
call R('r !printf ''\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('0r !echo top')
echo getpos("'a")[1:2]
set ff=unix
echo getpos("'a")[1:2]
call R('r !echo %:t')
call R('undojoin | r !echo uj')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r ! !')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
call R('r !')
call R('redo')
echo line('$')
normal! G
echo getpos("'a")[1:2]
normal! ma
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo hi')
echo getline('.')
call R('r !echo %:t')
set nomodified
normal! u
echo changenr()
call R('r !echo ${HOME+set} | wc -c')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo line('$')
normal! G
echo changenr()
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !!')
call R('r !printf ''''')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo #')
echo getpos("'a")[1:2]
mark a
call R('keepjumps r !echo kj')
echo b:changedtick
call R('r !printf ''x\r\ny\r\n''')
echo b:changedtick
call R('r !printf ''   ind\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''x\ny\nz\nw\nv''')
echo line('.') col('.')
call R('2r !printf ''x\n  y\nz''')
echo changenr()
call R('r !seq 1 20')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo getpos("'a")[1:2]
call R('silent r !echo quiet')
echo getpos("'a")[1:2]
call R('r !echo a | tr a b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\!b')
call R('r !printf ''no eol''')
echo line('$')
call R('r !false')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ${HOME+set} | wc -c')
echo line('.') col('.')
call R('r !printf ''a\n\nb\n\n''')
call R('r !echo a\\!b')
echo b:changedtick
call R('redo')
set ff=dos
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! gg
call R('$r !echo end')
call R('r !printf ''   ind\n''')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\ttab\n''')
call R('r ! !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set nomodified
echo getpos("'a")[1:2]
call R('r !echo a\\!b')
undo
echo undotree().seq_cur
call R('r!echo hi')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

enew
mark a
echo getline('.')
call R('$r !echo end')
echo getpos("'a")[1:2]
call R('0r !echo top')
call S()
enew
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

enew
echo getline('.')
call R('r !echo prev')
echo getpos("'a")[1:2]
set nomodified
set report=0
call R('r !false')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
2,3d
echo undotree().seq_cur
call R('r !printf ''\ttab\n''')
echo b:changedtick
call R('r !echo hi')
call R('r !echo \%')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo #')
echo line('.') col('.')
call R('r !')
echo undotree().seq_cur
call R('undojoin | r !echo uj')
call S()
undo
echo changenr()
buffer 1
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
normal! u
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('silent r !echo quiet')
call R('redo')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !')
echo getline('.')
normal! gg
echo undotree().seq_cur
call R('undojoin | r !echo uj')
echo getpos("'a")[1:2]
call R('r !echo prev')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set ff=dos
set ff=unix
echo undotree().seq_cur
set report=100
echo line('.') col('.')
call R('redo')
echo line('.') col('.')
call R('r !echo hi')
echo b:changedtick
call R('r! ')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
enew
call R('r! ')
call R('r !echo %')
call S()
call R('r !echo out; echo err >&2')
call R('redo')
echo undotree().seq_cur
call R('r !printf ''x\r\ny\r\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo out; echo err >&2')
echo line('.') col('.')
3
echo line('.') col('.')
call R('$r !echo end')
echo changenr()
enew
echo v:shell_error
call R('r !printf ''\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo ''%''')
call R('r !printf ''\ttab\n''')
echo changenr()
call R('$r !echo end')
echo changenr()
call R('r !')
echo undotree().seq_cur
call R('r !echo one && !')
echo line('$')
call R('r !!')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo changenr()
call R('r !echo hi')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=100
echo b:changedtick
call R('r !echo hi')
3
call R('r !printf ''no eol''')
echo getpos("'a")[1:2]
call R('r ! !')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('1,3r !echo rng')
echo getpos("'a")[1:2]
undo
set shell=/bin/sh
echo changenr()
set ff=unix
call R('r !echo x ! y')
call R('r !echo one && !')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
normal! gg
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo getpos("'a")[1:2]
buffer 1
call S()
enew
echo b:changedtick
call R('r !echo a\\!b')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=100
call R('r !printf ''\n''')
call R('r !echo one && !')
2,3d
call R('r !printf ''\ttab\n''')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r ! !')
echo b:changedtick
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getline('.')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
set report=0
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set nomodified
echo b:changedtick
buffer 1
mark a
set report=0
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

3
echo v:shell_error
3
call R('r !seq 1 20')
echo v:shell_error
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
normal! gg
echo b:changedtick
call R('r !echo %:t')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
call R('r !echo ${HOME+set} | wc -c')
echo b:changedtick
normal! G
echo line('$')
call R('r !echo ''%''')
call R('keepjumps r !echo kj')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo x ! y')
call R('r !printf ''\ttab\n''')
call R('r !printf ''\n''')
call S()
call R('r!echo hi')
echo v:shell_error
3
echo getpos("'a")[1:2]
call R('r !!')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %:t')
echo undotree().seq_cur
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('undojoin | r !echo uj')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo line('$')
call R('r !exit 3')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\0b\n''')
echo v:shell_error
call R('$r !echo end')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''''')
echo undotree().seq_cur
buffer 1
call R('r !echo prev')
call R('r ! !')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo hi')
echo undotree().seq_cur
set report=0
echo getpos("'a")[1:2]
normal! u
echo undotree().seq_cur
set nomodified
call R('r !echo a\!b')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
call S()
call R('r !printf ''x\ny\nz\nw\nv''')
2,3d
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''x\r\ny\r\n''')
echo b:changedtick
set shell=/bin/sh
call S()
normal! ma
echo undotree().seq_cur
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo ${HOME+set} | wc -c')
echo line('$')
call R('r !echo ''%''')
echo getline('.')
set ff=dos
echo b:changedtick
call R('r !!')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''no eol''')
call S()
call R('r !printf ''no eol''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('1,3r !echo rng')
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
echo getpos("'a")[1:2]
$
echo undotree().seq_cur
call R('r !echo \%')
echo v:shell_error
call R('r !echo %:t')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo line('$')
call R('r !printf ''a\0b\n''')
echo b:changedtick
call R('r !echo %:t')
call R('r !printf ''x\ny\nz\nw\nv''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\!b')
set nomodified
echo b:changedtick
call R('r !printf ''\ttab\n''')
set shell=/bin/sh
echo getpos("'a")[1:2]
call R('r !seq 1 20')
call S()
call R('r !')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
echo getline('.')
set report=100
normal! gg
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('$r !echo end')
echo line('.') col('.')
call R('r !seq 1 20')
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set ff=dos
call R('r !echo a | tr a b')
echo b:changedtick
call R('r! echo hi')
echo v:shell_error
call R('r !echo nonexistentcmd_zz: command not found >&2; exit 127')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''\n''')
buffer 1
echo undotree().seq_cur
set shell=/bin/sh
call R('r !printf ''   ind\n''')
echo undotree().seq_cur
set ff=dos
echo line('$')
call R('r!echo hi')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
echo getline('.')
mark a
$
echo line('$')
normal! u
call R('redo')
echo b:changedtick
call R('r !printf ''\ttab\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('2r !printf ''x\n  y\nz''')
call R('$r !echo end')
call R('r !echo ''%''')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('redo')
call S()
mark a
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

2,3d
call R('2r !printf ''x\n  y\nz''')
set ff=unix
echo getline('.')
call R('r !echo a\\!b')
call S()
call R('r !printf ''   ind\n''')
echo getline('.')
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
normal! gg
call R('2r !printf ''x\n  y\nz''')
call R('r !printf ''no eol''')
call R('r !echo prev')
echo b:changedtick
call R('r !exit 3')
echo undotree().seq_cur
call R('2r !printf ''x\n  y\nz''')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
call R('1,3r !echo rng')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo %')
echo b:changedtick
normal! u
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a | tr a b')
echo line('.') col('.')
normal! u
echo undotree().seq_cur
call R('r! ')
echo undotree().seq_cur
buffer 1
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set shell=/bin/sh
echo line('$')
call R('r! echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo hi')
call R('0r !echo top')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set shell=/bin/sh
echo getline('.')
call R('undojoin | r !echo uj')
echo changenr()
set report=100
echo undotree().seq_cur
call R('r !printf ''x\ny\nz\nw\nv''')
echo getline('.')
call R('r !seq 1 20')
normal! gg
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r!echo hi')
call R('r !echo ''%''')
call R('0r !echo top')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !')
call S()
call R('r !echo out; echo err >&2')
echo v:shell_error
call R('r !printf ''\ttab\n''')
echo line('$')
call R('r! ')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r!echo hi')
echo line('$')
2,3d
echo changenr()
call R('r !echo x ! y')
echo getline('.')
call R('r !echo ''%''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\\!b')
call R('r !echo ${HOME+set} | wc -c')
call R('$r !echo end')
call S()
call R('r !echo a\!b')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
mark a
echo b:changedtick
call R('r !printf ''no eol''')
call R('undojoin | r !echo uj')
echo undotree().seq_cur
set nomodified
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
echo changenr()
3
echo getline('.')
call R('r !echo one && !')
echo line('$')
undo
echo b:changedtick
call R('r !printf ''x\ny\nz\nw\nv''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo %')
echo b:changedtick
normal! ma
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !')
echo changenr()
call R('r !echo ''%''')
echo v:shell_error
call R('r !echo prev')
echo line('.') col('.')
call R('r !echo a | tr a b')
call R('r !printf ''x\ny\nz\nw\nv''')
echo undotree().seq_cur
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

mark a
call R('r !printf ''no eol''')
call R('r !echo prev')
echo line('$')
call R('r! ')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''a\n\nb\n\n''')
echo b:changedtick
call R('r !echo x ! y')
echo getpos("'a")[1:2]
call R('r ! !')
call R('r !echo %:t')
buffer 1
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('undojoin | r !echo uj')
echo getpos("'a")[1:2]
call R('1,3r !echo rng')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo hi')
echo undotree().seq_cur
buffer 1
echo line('$')
call R('r !echo #')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('keepjumps r !echo kj')
echo undotree().seq_cur
2,3d
call R('r !echo %:t')
echo line('$')
call R('r !echo prev')
call R('r !exit 3')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! ')
call S()
call R('r !!')
echo b:changedtick
call R('r !printf ''''')
call R('1,3r !echo rng')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo x ! y')
call R('1,3r !echo rng')
echo b:changedtick
call R('r !printf ''\ttab\n''')
call R('r !echo out; echo err >&2')
echo b:changedtick
call R('r !echo ''%''')
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('0r !echo top')
call R('r! echo hi')
call S()
set shell=/bin/sh
call R('r !echo ''%''')
echo getpos("'a")[1:2]
call R('r !echo hi')
echo getline('.')
3
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !false')
echo b:changedtick
call R('r !printf ''a\n\nb\n\n''')
echo b:changedtick
call R('r! ')
call R('r !echo ${HOME+set} | wc -c')
call R('r !printf ''   ind\n''')
call R('r !echo one && !')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !echo a | tr a b')
echo getpos("'a")[1:2]
call R('r !echo ''%''')
echo line('.') col('.')
buffer 1
call R('r !echo x ! y')
echo getpos("'a")[1:2]
call R('redo')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !printf ''\n''')
echo undotree().seq_cur
call R('r !echo x ! y')
echo b:changedtick
call R('$r !echo end')
echo undotree().seq_cur
call R('r !printf ''   ind\n''')
echo changenr()
set report=0
echo v:shell_error
call R('r !echo #')
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !exit 3')
call R('r !false')
echo changenr()
undo
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !exit 3')
echo getline('.')
normal! gg
call R('r !echo hi')
echo getline('.')
call R('r !echo %:t')
call R('r !seq 1 20')
call S()
set nomodified
echo line('$')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''\ttab\n''')
echo v:shell_error
normal! G
echo getline('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('1,3r !echo rng')
echo changenr()
normal! 3G
echo line('.') col('.')
call R('r !echo one && !')
call R('r !printf ''a\0b\n''')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''''')
echo v:shell_error
call R('r !echo out; echo err >&2')
echo getline('.')
call R('r !printf ''   ind\n''')
echo line('$')
3
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
set report=100
echo undotree().seq_cur
set report=100
call R('r !echo %:t')
echo getpos("'a")[1:2]
call R('r !printf ''x\r\ny\r\n''')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo prev')
echo line('$')
call R('r! ')
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r ! !')
call R('redo')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a\!b')
echo line('$')
call R('r !printf ''''')
call R('r !exit 3')
echo line('.') col('.')
call R('r !printf ''\n''')
echo changenr()
call R('r! echo hi')
echo line('.') col('.')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('keepjumps r !echo kj')
echo getpos("'a")[1:2]
call R('r !echo prev')
echo b:changedtick
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
$
set shell=/bin/sh
echo undotree().seq_cur
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

normal! 3G
call R('r! echo hi')
3
echo line('.') col('.')
set nomodified
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r !seq 1 20')
echo undotree().seq_cur
call R('r!echo hi')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
undo
call S()
mark a
echo line('.') col('.')
call R('r !false')
call S()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''x\r\ny\r\n''')
echo b:changedtick
call R('r !echo a\!b')
echo b:changedtick
normal! ma
call R('r !echo prev')
echo changenr()
enew
enew
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''%s\n'' 1 2 3 4 5 6')
set shell=/bin/sh
echo v:shell_error
call R('r !exit 3')
echo v:shell_error
call R('2r !printf ''x\n  y\nz''')
echo getpos("'a")[1:2]
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
3
call R('r !seq 1 20')
echo getpos("'a")[1:2]
call R('r !printf ''%s\n'' 1 2 3 4 5 6')
call R('r !printf ''a\0b\n''')
echo undotree().seq_cur
call R('redo')
call R('r !echo out; echo err >&2')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !printf ''   ind\n''')
call R('r !printf ''\ttab\n''')
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r !echo a | tr a b')
mark a
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

call R('r! echo hi')
echo getpos("'a")[1:2]
normal! G
echo b:changedtick
call R('r !echo x ! y')
3
echo changenr()
call S()
"---
call writefile(['a', 'b', '  c', 'd'], 'f.zzz')
call writefile(['o1', 'o2'], 'g.zzz')
edit f.zzz
badd g.zzz
function! S() abort
  echo 'S' getline(1, '$') line('.') col('.') getpos("'[")[1:2] getpos("']")[1:2] v:shell_error &modified
endfunction
function! R(cmd) abort
  try
    execute a:cmd
  catch
    echo 'ERR' v:exception
  endtry
endfunction

set report=1000
call R('r! echo hi')
echo getline('.')
normal! u
call R('r !echo #')
set report=0
echo b:changedtick
call R('r !echo prev')
echo changenr()
set ff=unix
echo changenr()
call S()
