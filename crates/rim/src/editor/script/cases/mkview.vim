call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview x.vim')
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview x.vim')
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent 3,6fold
silent 4,5fold
normal! zR
silent 8,10fold
call MK('mkview 2')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent 3,6fold
normal! zO
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
set nowrap
call setline(5, repeat('y', 200))
5
normal! 150|
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
set nowrap
call setline(5, repeat('y', 200))
5
normal! $
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 1')
call LV('1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call LV('')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call LV('5')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
enew
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
enew
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
enew
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=junk
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,folds
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,cursor,options,localoptions,slash,unix
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vdir?
set vop?
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent 3,6fold
call MK('mkview 1')
normal! zE
call LV('1')
echo foldclosed(3) foldclosedend(3)
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent 3,6fold
normal! zRzc
call MK('mkview 1')
normal! zE
call LV('1')
echo foldclosed(3) foldclosedend(3) line('.')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent 3,6fold
normal! zR
silent 4,5fold
normal! zc
call MK('mkview 7')
normal! zE
call LV('7')
echo map(range(1,8), 'foldclosed(v:val)')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
doautocmd BufRead
doautocmd NoSuch
doautocmd * x
doautoall BufRead
doautoall <nomodeline> BufRead
doautocmd
doautoall
doautocmd BufRead,BufEnter
doautocmd BufRead,No
doautocmd BufRead foo
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
arglocal
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
args f.zzz
arglocal
argadd f.zzz
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
arglocal f.zzz
argglobal
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
noh
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
let @/ = 'line'
set nohls
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nohls
noh
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set hls
noh
/line
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set hls
/line
noh
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set bt=nofile
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set bt=nofile
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set bt=nowrite
silent 3,5fold
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set bt=help
call MK('mkview x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
let &vdir = 'vd2'
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
let &vdir = 'vd/'
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
let &vdir = 'vd/a/b'
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
let &vdir = 'f.zzz'
call MK('mkview 1')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview .')
call MK('mkview vd')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 1 2')
call MK('mkview 1|echo ''x''')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=marker
silent! 33,40fold
normal! zC
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zt
normal! 20zl
silent! 16,16fold
set fdl=1
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,options
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
set fdl=0
silent! 7,13fold
set vop=folds,cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdn=1
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 22,22fold
normal! zz
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nowrap
13
25
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=indent
silent! 26,27fold
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 22,26fold
normal! zM
normal! za
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
37
set fdm=manual
set fen
set fdl=3
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
set vop=folds,options
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 5,7fold
silent! 36,37fold
silent! 14,14fold
silent! 27,34fold
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
normal! zX
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 9,14fold
normal! zD
normal! zt
normal! za
silent! 5,6fold
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
35
33
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zo
normal! zX
silent! 22,29fold
16
17
normal! zC
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,23fold
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,cursor
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
34
normal! $
normal! zs
normal! zv
silent! 30,33fold
silent! 18,21fold
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 35,40fold
normal! 10
silent! 1,8fold
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,31fold
set vop=localoptions
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! ze
set fdn=1
1
set vop=localoptions
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
silent! 25,26fold
normal! zb
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 29,34fold
normal! zo
silent! 5,11fold
set wrap
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
19
normal! za
silent! 25,28fold
set vop=folds
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
27
silent! 1,7fold
silent! 3,11fold
set fdn=1
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
26
silent! 32,34fold
normal! zE
silent! 27,27fold
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,26fold
normal! zv
normal! zv
silent! 34,40fold
silent! 27,35fold
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
normal! 5zl
set fml=2
normal! zc
set fdm=marker
set fdl=0
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
2
set vop=
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 7,7fold
silent! 36,40fold
set fen
silent! 14,16fold
normal! 20zl
silent! 30,31fold
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
23
silent! 24,24fold
normal! zc
set vop=
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdi=x
set wrap
normal! za
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 22,26fold
1
normal! zb
normal! zz
normal! ^
set vop=localoptions
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 8,14fold
normal! zt
set fdl=3
13
silent! 17,21fold
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zv
silent! 3,9fold
set fdn=1
normal! zt
set vop=folds,options
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
20
31
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 25,25fold
set fdm=manual
silent! 15,21fold
normal! $
30
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=marker
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
17
normal! zE
set fdl=0
20
normal! zO
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 16,24fold
normal! zt
silent! 17,23fold
silent! 3,4fold
silent! 18,19fold
set fdl=1
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
set fdl=3
set wrap
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 21,25fold
12
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 6,12fold
normal! zO
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 6,10fold
21
set vop=cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
normal! 3w
20
normal! zM
silent! 24,24fold
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 37,40fold
set nowrap
silent! 30,34fold
set nowrap
37
normal! zb
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nowrap
34
set fdl=2
set wrap
5
set vop=
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
normal! zv
silent! 8,14fold
set fmr=<<,>>
silent! 25,27fold
normal! zX
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=1
set fdi=x
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 31,39fold
silent! 12,16fold
20
normal! zb
set vop=cursor,curdir
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
6
set fdm=marker
normal! zb
set nowrap
set fdm=marker
set vop=folds
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=1
set vop=folds,cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
set vop=folds
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! ^
normal! zM
set fen
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
set vop=localoptions
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! $
normal! 3w
set fdl=0
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zv
silent! 10,14fold
set vop=localoptions
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
silent! 25,26fold
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zo
silent! 7,9fold
normal! 7|
30
silent! 3,5fold
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 28,36fold
silent! 14,16fold
normal! zs
set fdi=x
normal! $
silent! 13,18fold
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
normal! zs
23
37
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zz
silent! 37,40fold
normal! 0
silent! 8,15fold
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
36
normal! zv
normal! zt
set fmr=<<,>>
set vop=cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 36,37fold
26
set wrap
normal! zc
3
8
set vop=localoptions
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 22,22fold
normal! zC
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
37
set fdl=3
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
set fml=2
set fdl=2
set fdl=1
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=indent
16
normal! zR
normal! 10
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=0
silent! 9,10fold
set fdm=indent
silent! 20,20fold
normal! zD
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
silent! 21,25fold
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 4,7fold
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zv
silent! 21,25fold
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
11
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 16,24fold
normal! ^
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=manual
silent! 6,13fold
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdi=x
silent! 37,38fold
silent! 13,16fold
silent! 36,36fold
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
38
silent! 32,32fold
silent! 36,40fold
normal! zX
set vop=localoptions
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
silent! 29,37fold
set fdl=3
38
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
12
silent! 2,9fold
set wrap
normal! 20zl
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 20,26fold
silent! 21,29fold
set nowrap
normal! 3w
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
24
normal! 3w
set fdl=3
3
set vop=localoptions
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fml=2
silent! 36,39fold
6
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 3w
normal! ze
set wrap
silent! 36,38fold
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
20
12
silent! 25,31fold
silent! 18,23fold
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 26,29fold
silent! 24,24fold
silent! 24,26fold
set fdl=2
normal! ze
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
silent! 33,35fold
set vop=folds,cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
9
normal! 3w
normal! 0
set vop=folds,options
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 2,9fold
set vop=folds,cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,24fold
normal! zb
silent! 28,29fold
normal! zD
set fmr=<<,>>
silent! 11,17fold
set vop=folds
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
set fdi=x
silent! 36,40fold
normal! $
normal! zE
set vop=folds,options
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! $
silent! 21,26fold
normal! zv
set vop=
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 35,40fold
normal! zo
normal! ze
silent! 9,17fold
silent! 32,37fold
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 15,19fold
normal! $
set fen
36
set vop=localoptions
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zM
normal! 7|
set vop=folds,options
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
24
16
set vop=folds
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
silent! 14,16fold
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=1
silent! 19,22fold
normal! ^
normal! 0
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zt
set fdm=manual
set fdl=2
set fen
normal! zE
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
set nowrap
normal! ze
10
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
silent! 13,18fold
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 20,21fold
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 36,40fold
silent! 19,22fold
normal! zz
normal! 20zl
set vop=folds,cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
14
normal! zb
set wrap
set wrap
set vop=cursor,curdir
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 37,39fold
silent! 25,30fold
18
normal! zO
set vop=
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
set fdl=1
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 35,38fold
silent! 12,17fold
silent! 38,39fold
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
set nowrap
normal! 0
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
normal! zv
normal! zo
normal! ze
25
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdn=1
silent! 3,3fold
set fdn=1
normal! zM
set vop=localoptions
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 17,21fold
silent! 3,8fold
silent! 23,30fold
silent! 1,7fold
silent! 18,21fold
silent! 36,40fold
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zt
normal! zE
silent! 12,18fold
silent! 30,37fold
silent! 14,22fold
normal! zv
set vop=cursor,curdir
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
silent! 14,16fold
set fdl=0
silent! 8,12fold
normal! zz
silent! 5,8fold
set vop=
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
10
normal! za
30
7
27
8
set vop=folds,cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
silent! 27,30fold
5
19
normal! $
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
22
normal! 20zl
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
normal! 7|
24
21
normal! $
normal! zz
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
normal! 20zl
set fdl=1
normal! zt
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zs
36
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
normal! 0
silent! 16,19fold
normal! zc
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 7,15fold
silent! 37,40fold
silent! 8,14fold
set vop=cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
2
silent! 20,28fold
normal! zC
silent! 14,18fold
27
set vop=cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
silent! 17,20fold
normal! zD
normal! zD
set vop=folds,cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
36
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
normal! 10
set fdl=0
silent! 38,40fold
normal! zb
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
34
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
silent! 37,38fold
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 10,12fold
set wrap
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
31
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 9,15fold
set fdl=3
normal! zE
normal! $
normal! zM
silent! 21,29fold
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 27,27fold
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
25
set fdl=1
set fdl=0
normal! zD
set vop=localoptions
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
silent! 26,31fold
silent! 32,35fold
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 5,9fold
normal! zX
silent! 12,18fold
set fdn=1
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
normal! zO
29
set nowrap
silent! 13,21fold
set vop=
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
set vop=
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! $
silent! 2,4fold
17
silent! 36,38fold
silent! 5,9fold
silent! 18,26fold
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 5zl
38
normal! zX
silent! 29,34fold
normal! zE
normal! zo
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fen
normal! zz
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
12
23
set fen
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=marker
set vop=folds
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
2
set nowrap
silent! 34,36fold
normal! zt
silent! 20,20fold
10
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,28fold
silent! 26,26fold
set fdm=indent
normal! za
normal! 3w
silent! 10,13fold
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fmr=<<,>>
normal! ^
silent! 2,4fold
normal! zX
normal! zM
6
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zv
normal! zM
15
set vop=cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zo
silent! 3,9fold
set vop=cursor,curdir
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 11,18fold
set vop=
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nofen
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
set fdl=0
normal! zt
normal! zE
35
set fdl=0
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
set vop=folds,options
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zt
silent! 31,31fold
38
19
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 7|
normal! zR
normal! zD
silent! 21,23fold
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
silent! 11,18fold
19
set fdi=x
set vop=folds
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
normal! zv
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 37,40fold
silent! 21,28fold
normal! zo
set vop=folds,options
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 5zl
set fdn=1
normal! zD
normal! zs
set vop=localoptions
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zv
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 12,13fold
set nowrap
set fmr=<<,>>
normal! zM
silent! 19,25fold
normal! zX
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
26
normal! zc
normal! zR
set fdm=marker
normal! ^
30
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
set fdi=x
normal! zt
normal! zX
normal! zt
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
silent! 38,40fold
silent! 21,27fold
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
35
silent! 16,23fold
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
27
set wrap
normal! zz
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zO
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 7,14fold
silent! 17,17fold
normal! zC
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
16
set nowrap
silent! 37,39fold
set vop=folds,options
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 16,23fold
normal! zb
normal! zX
26
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 28,31fold
21
normal! za
set vop=folds,options
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
set fdm=manual
silent! 30,36fold
silent! 20,23fold
normal! za
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 25,28fold
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
normal! zv
normal! 7|
normal! zt
silent! 37,40fold
32
set vop=folds,options
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nofen
normal! za
set vop=folds,options
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
normal! zM
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
normal! zE
set vop=cursor
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 6,6fold
set vop=folds,cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 38,38fold
normal! 7|
normal! zO
set vop=cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
23
21
normal! zC
silent! 12,14fold
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=manual
silent! 32,32fold
normal! 20zl
silent! 3,8fold
set fdl=3
silent! 7,13fold
set vop=folds
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=0
normal! zM
set nofen
set vop=folds,cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 12,13fold
silent! 7,14fold
normal! ^
set fdm=marker
set vop=cursor,curdir
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 29,37fold
normal! zo
silent! 26,26fold
normal! zO
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
15
silent! 16,24fold
normal! zb
silent! 19,27fold
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor,curdir
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
silent! 12,13fold
16
set vop=folds,options
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fen
set fdl=1
set fdl=0
normal! zz
set vop=cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 11,18fold
normal! zv
silent! 8,8fold
set fdn=1
set fdm=marker
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 13,14fold
silent! 12,15fold
normal! zE
4
set vop=cursor,curdir
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 8,8fold
normal! zE
normal! zM
32
set vop=folds,options
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
set vop=folds
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=marker
silent! 3,3fold
silent! 25,27fold
silent! 3,5fold
normal! 5zl
set vop=cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 37,40fold
silent! 1,8fold
normal! zE
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
9
normal! zR
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
set vop=
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 7|
normal! zs
37
silent! 4,10fold
normal! zO
normal! zb
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
set vop=localoptions
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 1,1fold
normal! za
normal! zv
set fmr=<<,>>
31
set vop=localoptions
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
set vop=cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
normal! zs
normal! zt
set fmr=<<,>>
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 20zl
7
normal! za
normal! zR
normal! zX
normal! zv
set vop=
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=1
silent! 31,35fold
33
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zo
33
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! $
silent! 26,34fold
silent! 10,17fold
set vop=cursor,curdir
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 10,17fold
normal! zC
set fdm=indent
set fdm=marker
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 3w
silent! 4,8fold
set fdn=1
set nowrap
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdi=x
silent! 32,36fold
normal! zR
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 4,10fold
set fen
silent! 35,40fold
normal! zz
set vop=
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
set fdm=indent
silent! 7,10fold
silent! 27,34fold
set vop=folds,options
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
34
24
set wrap
36
set wrap
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
normal! zv
6
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
silent! 27,28fold
silent! 36,36fold
silent! 30,37fold
normal! zD
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
normal! zX
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
11
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=3
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 4,6fold
normal! 10
silent! 11,15fold
normal! zO
set wrap
silent! 14,15fold
set vop=folds
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
14
17
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 35,40fold
normal! zv
normal! zD
silent! 32,35fold
set vop=
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 6,6fold
9
silent! 19,27fold
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 7|
silent! 25,30fold
set fdn=1
normal! $
set vop=cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 7|
silent! 22,22fold
15
set fdl=1
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! ze
normal! zE
set fdi=x
normal! zM
normal! 5zl
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
silent! 22,29fold
silent! 5,5fold
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fml=2
silent! 3,8fold
normal! zO
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 8,11fold
silent! 31,31fold
set fdl=0
34
silent! 7,13fold
set nowrap
set vop=folds,cursor
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
normal! zt
normal! 20zl
normal! zo
normal! zz
set fdm=manual
set vop=cursor,curdir
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 25,29fold
normal! zt
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 25,32fold
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
normal! zD
set vop=folds
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 30,37fold
normal! zO
normal! 7|
normal! zt
silent! 6,10fold
set vop=folds,options
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
set fdl=1
silent! 14,16fold
silent! 8,8fold
set fdi=x
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 32,32fold
set fdm=manual
normal! $
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
normal! 7|
silent! 26,29fold
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 20zl
normal! ^
silent! 6,11fold
set vop=
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! ^
5
1
set fdm=indent
silent! 21,28fold
normal! zt
set vop=cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
set fml=2
silent! 7,11fold
set fdl=3
normal! zX
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
set vop=folds,cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zs
silent! 23,27fold
normal! 10
set vop=folds
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 35,37fold
normal! ze
silent! 21,29fold
normal! 10
normal! 20zl
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
36
set fdm=indent
normal! zo
9
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
29
silent! 34,34fold
set fmr=<<,>>
silent! 27,32fold
normal! 3w
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
normal! zR
normal! zt
4
normal! zc
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 32,38fold
36
normal! zD
silent! 2,7fold
normal! zc
normal! 7|
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 3,3fold
set vop=
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zM
normal! zO
4
17
normal! zs
silent! 36,40fold
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
13
19
normal! zv
normal! zR
silent! 30,36fold
set vop=cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set nowrap
normal! zb
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zD
11
set fdm=marker
normal! zD
set vop=folds,options
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 28,32fold
set vop=folds,cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! za
silent! 37,40fold
silent! 30,31fold
set fdl=0
set vop=folds,options
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 8,14fold
normal! 5zl
silent! 6,12fold
silent! 7,8fold
normal! zv
silent! 18,26fold
set vop=cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 9,10fold
silent! 3,6fold
normal! zc
set vop=cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 26,28fold
normal! zc
silent! 13,21fold
set vop=localoptions
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=2
silent! 36,36fold
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 3,6fold
silent! 7,10fold
set fdl=2
silent! 1,3fold
normal! za
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zc
set fdl=1
normal! zX
silent! 36,36fold
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 29,33fold
set fdm=expr fde=getline(v:lnum)=~'x'?1:0
set vop=folds,options
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zb
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 34,36fold
normal! za
silent! 33,40fold
34
silent! 7,11fold
set vop=localoptions
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
silent! 10,18fold
set vop=
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
8
normal! zD
normal! zv
set vop=folds,cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 3w
normal! 10
23
silent! 10,12fold
set nowrap
normal! zt
set vop=cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zR
normal! zo
set nowrap
normal! zt
set fml=2
silent! 11,18fold
set vop=folds,options
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
normal! za
normal! zb
set vop=cursor,curdir
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 10
normal! zX
set fen
normal! zb
normal! zt
set vop=folds,cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 32,33fold
normal! zs
silent! 4,10fold
normal! zX
silent! 3,6fold
24
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 11,18fold
set fdl=1
normal! zo
set vop=localoptions
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 1,5fold
set fdl=1
normal! zz
silent! 7,7fold
silent! 3,11fold
set vop=folds,cursor
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 36,39fold
35
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 24,30fold
set nofen
set vop=cursor,curdir
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 23,29fold
silent! 23,23fold
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdl=0
silent! 34,40fold
normal! ^
set vop=localoptions
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
17
31
set fdl=3
set vop=folds
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fmr=<<,>>
set vop=folds,options
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 33,36fold
2
12
set vop=cursor
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
normal! zC
35
set fdm=marker
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zC
set vop=cursor,curdir
call MK('mkview! x.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zE
set vop=localoptions
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! 0
silent! 18,24fold
silent! 34,40fold
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
9
set nofen
normal! 0
normal! zX
set fdn=1
set vop=folds,cursor
call MK('mkview 0')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 4,10fold
25
normal! zO
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
22
silent! 34,36fold
normal! zs
normal! zo
normal! zM
set vop=cursor
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 34,40fold
set fdl=2
normal! 7|
set vop=cursor,curdir
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 8,10fold
set vop=
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zM
call MK('mkview y.vim')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
set fmr=<<,>>
18
set fdi=x
2
normal! zo
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
32
normal! zc
normal! ^
normal! zb
22
normal! zR
set vop=folds,options
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 12,18fold
normal! zE
normal! ^
set fdl=3
set vop=folds
call MK('mkview!')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 33,40fold
set vop=folds,cursor
call MK('mkview a b')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
silent! 3,9fold
silent! 7,13fold
set vop=folds
call MK('mkview 3')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set fdi=x
silent! 18,20fold
11
set vop=localoptions
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
call MK('mkview 12')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
normal! zX
set fdl=3
silent! 4,4fold
set vop=folds,cursor
call MK('mkview')
call Show()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 4 == 0 ? "  x" : "")'), 'f.zzz')
edit f.zzz
set viewdir=vd
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! LV(a) abort
  try
    execute 'loadview' a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! MK(a) abort
  try
    execute a:a
  catch
    echo Rep(v:exception, substitute(getcwd(), '/', '=+', 'g'))
  endtry
endfunction
function! Show() abort
  let cwd = getcwd()
  let ncwd = substitute(cwd, '/', '=+', 'g')
  for f in sort(glob('vd/*', 0, 1) + filter(glob('*.vim', 0, 1), 'v:val !=# "case.vim"'))
    echo Rep(f, ncwd)
    for l in readfile(f)
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endfor
  endfor
endfunction
set wrap
silent! 22,29fold
normal! 3w
34
set vop=folds
call MK('mkview!')
call Show()
